# Helper functions for the exchange-rate forecasting project.
# The code keeps the main dissertation workflow reproducible while splitting
# the original long R script into smaller project files.

ensure_project_dirs = function() {
  dirs = c(
    "data/processed",
    "outputs/figures",
    "outputs/tables",
    "outputs/models"
  )
  for (d in dirs) {
    if (!dir.exists(d)) dir.create(d, recursive = TRUE, showWarnings = FALSE)
  }
}

`%||%` = function(x, y) {
  if (is.null(x) || length(x) == 0 || is.na(x)) y else x
}

rng_reset = function(tag) {
  base = 777
  set.seed(as.integer(base + sum(utf8ToInt(tag))))
}

parse_mixed_date = function(x) {
  x = as.character(x)
  out = suppressWarnings(lubridate::ymd(x))
  if (all(is.na(out))) out = suppressWarnings(lubridate::mdy(x))
  if (all(is.na(out))) out = suppressWarnings(lubridate::dmy(x))
  if (all(is.na(out))) out = suppressWarnings(lubridate::ymd(paste0(x, "-01")))
  out
}

read_fx_pair = function(path) {
  data = readr::read_csv(path, show_col_types = FALSE)

  data = data |>
    dplyr::select(Date, Price) |>
    dplyr::mutate(
      Date = lubridate::mdy(Date),
      Price = as.numeric(gsub(",", "", Price))
    ) |>
    dplyr::filter(!is.na(Date), !is.na(Price)) |>
    dplyr::arrange(Date)

  data
}

add_log_features = function(data) {
  data |>
    dplyr::mutate(
      log_price = log(Price),
      slog = 100 * log_price,
      log_return = c(NA, diff(log_price))
    )
}

add_seasonally_adjusted_returns = function(data, frequency = 365) {
  return_ts = stats::ts(stats::na.omit(data$log_return), frequency = frequency)
  stl_fit = stats::stl(return_ts, s.window = "periodic")
  adjusted = as.numeric(return_ts - stl_fit$time.series[, "seasonal"])

  data$log_return_sa = c(NA, adjusted)
  data$sr_sa = 100 * data$log_return_sa
  data
}

prepare_fx_pair = function(path, split_date = as.Date("2024-01-01")) {
  full_data = read_fx_pair(path) |>
    add_log_features() |>
    add_seasonally_adjusted_returns()

  train_data = full_data |>
    dplyr::filter(Date < split_date)

  test_data = full_data |>
    dplyr::filter(Date >= split_date, Date < as.Date("2025-01-01"))

  list(full = full_data, train = train_data, test = test_data)
}

pmf_5step_from_returns = function(sr_sa_vec) {
  z = round(stats::na.omit(sr_sa_vec))
  tab = table(z)
  bins = as.character(-2:2)
  tab5 = stats::setNames(rep(0, length(bins)), bins)
  tab5[names(tab)] = as.numeric(tab)
  total = sum(tab5)

  p = (tab5["-1"] + tab5["1"]) / (2 * total)
  q = (tab5["-2"] + tab5["2"]) / (2 * total)
  p0 = 1 - 2 * p - 2 * q

  list(p = as.numeric(p), q = as.numeric(q), p0 = as.numeric(p0), rounded_steps = z)
}

pmf_3step_from_returns = function(sr_sa_vec) {
  z = round(stats::na.omit(sr_sa_vec))
  tab = table(z)

  count_minus1 = as.numeric(tab[as.character(-1)] %||% 0)
  count_plus1 = as.numeric(tab[as.character(1)] %||% 0)
  total = sum(tab)

  p = (count_minus1 + count_plus1) / (2 * total)
  p0 = 1 - 2 * p

  list(p = as.numeric(p), p0 = as.numeric(p0), rounded_steps = z)
}

slog = function(price) {
  100 * log(price)
}

from_slog = function(x) {
  exp(x / 100)
}

rmse = function(actual, predicted) {
  sqrt(mean((actual - predicted)^2, na.rm = TRUE))
}

rmse_by_horizon = function(predicted_matrix, actual_vector, horizons = c(21, 126, 252)) {
  result = lapply(horizons, function(h) {
    h = min(h, nrow(predicted_matrix), length(actual_vector))
    errors = predicted_matrix[1:h, , drop = FALSE] - actual_vector[1:h]
    sqrt(colMeans(errors^2, na.rm = TRUE))
  })
  names(result) = paste0(horizons, "d")
  result
}

simulate_random_walk = function(train_data, test_data, pair_name, pmf, model_type = "discrete",
                                 nsim = 1000, horizons = c(21, 126, 252), seed_tag = "RW") {
  rng_reset(seed_tag)

  n = nrow(test_data)
  x0 = tail(train_data$slog, 1)
  drift = mean(stats::na.omit(train_data$sr_sa))
  actual = slog(test_data$Price)
  t_vec = seq_len(n)

  if (model_type == "discrete") {
    if (pair_name == "EUR/USD") {
      steps = c(-1, 0, 1)
      probs = c(pmf$p, pmf$p0, pmf$p)
    } else {
      steps = c(-2, -1, 0, 1, 2)
      probs = c(pmf$q, pmf$p, pmf$p0, pmf$p, pmf$q)
    }
    shocks = matrix(sample(steps, size = n * nsim, replace = TRUE, prob = probs), nrow = n, ncol = nsim)
  } else {
    sigma = stats::sd(stats::na.omit(train_data$sr_sa))
    shocks = matrix(stats::rnorm(n * nsim, mean = 0, sd = sigma), nrow = n, ncol = nsim)
  }

  paths = x0 + drift * t_vec + apply(shocks, 2, cumsum)
  rmse_values = rmse_by_horizon(paths, actual, horizons)
  mean_rmse = sapply(rmse_values, mean)

  list(paths = paths, rmse_values = rmse_values, mean_rmse = mean_rmse)
}

score_single_path = function(pred_slog, actual_prices, horizons = c(21, 126, 252)) {
  actual_slog = slog(actual_prices)
  sapply(horizons, function(h) {
    h = min(h, length(pred_slog), length(actual_slog))
    rmse(actual_slog[1:h], pred_slog[1:h])
  })
}

save_csv = function(data, path) {
  readr::write_csv(data, path)
  message("Saved: ", path)
}

save_plot = function(plot_object, path, width = 9, height = 5, dpi = 200) {
  ggplot2::ggsave(path, plot_object, width = width, height = height, dpi = dpi)
  message("Saved: ", path)
}
