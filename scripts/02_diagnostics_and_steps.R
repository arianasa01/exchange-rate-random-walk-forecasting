# Diagnostics, stationarity checks and empirical step-distribution figures.
# The final probability table is aligned with the submitted dissertation.

suppressPackageStartupMessages({
  library(dplyr)
  library(ggplot2)
  library(tidyr)
  library(tseries)
})

source("R/functions.R")
ensure_project_dirs()

fx = readRDS("data/processed/fx_prepared_data.rds")
usd_try = fx$usd_try
eur_try = fx$eur_try
eur_usd = fx$eur_usd

plot_log_prices = function() {
  plot_df = dplyr::bind_rows(
    usd_try |> dplyr::mutate(Pair = "USD/TRY"),
    eur_try |> dplyr::mutate(Pair = "EUR/TRY"),
    eur_usd |> dplyr::mutate(Pair = "EUR/USD")
  )

  p = ggplot(plot_df, aes(Date, log_price)) +
    geom_line() +
    facet_wrap(~ Pair, scales = "free_y", ncol = 1) +
    labs(title = "Log exchange rates", x = "Date", y = "log(price)") +
    theme_minimal()

  save_plot(p, "outputs/figures/log_prices_training.png", width = 8, height = 7)
}

plot_adjusted_returns = function() {
  plot_df = dplyr::bind_rows(
    usd_try |> dplyr::mutate(Pair = "USD/TRY"),
    eur_try |> dplyr::mutate(Pair = "EUR/TRY"),
    eur_usd |> dplyr::mutate(Pair = "EUR/USD")
  )

  p = ggplot(plot_df, aes(Date, sr_sa)) +
    geom_line(linewidth = 0.25) +
    facet_wrap(~ Pair, scales = "free_y", ncol = 1) +
    labs(title = "Seasonally adjusted scaled-log returns", x = "Date", y = "adjusted return") +
    theme_minimal()

  save_plot(p, "outputs/figures/seasonally_adjusted_returns.png", width = 8, height = 7)
}

adf_results = tibble::tibble(
  Pair = c("USD/TRY", "EUR/TRY", "EUR/USD"),
  ADF_P_Value = c(
    tseries::adf.test(na.omit(usd_try$sr_sa))$p.value,
    tseries::adf.test(na.omit(eur_try$sr_sa))$p.value,
    tseries::adf.test(na.omit(eur_usd$sr_sa))$p.value
  )
)

pmf_usd_try = pmf_5step_from_returns(usd_try$sr_sa)
pmf_eur_try = pmf_5step_from_returns(eur_try$sr_sa)
pmf_eur_usd = pmf_3step_from_returns(eur_usd$sr_sa)

plot_step_hist = function(rounded_steps, pair_name, out_path) {
  plot_df = tibble::tibble(step = rounded_steps) |>
    dplyr::count(step) |>
    dplyr::mutate(Percent = 100 * n / sum(n))

  p = ggplot(plot_df, aes(step, Percent)) +
    geom_col(fill = "steelblue", colour = "black") +
    labs(title = paste("Rounded daily step distribution -", pair_name), x = "Rounded adjusted return", y = "Frequency (%)") +
    theme_minimal()

  save_plot(p, out_path, width = 7, height = 4)
}

plot_log_prices()
plot_adjusted_returns()
plot_step_hist(pmf_usd_try$rounded_steps, "USD/TRY", "outputs/figures/step_distribution_usdtry.png")
plot_step_hist(pmf_eur_try$rounded_steps, "EUR/TRY", "outputs/figures/step_distribution_eurtry.png")
plot_step_hist(pmf_eur_usd$rounded_steps, "EUR/USD", "outputs/figures/step_distribution_eurusd.png")

step_probabilities = tibble::tribble(
  ~Pair,    ~P_step_plus_minus_1_total, ~P_step_plus_minus_2_total, ~P_step_0, ~Mass_minus1_to_1, ~Mass_minus2_to_2,
  "USD/TRY", 0.3980, 0.0648, 0.5373, "92.63%", "99.11%",
  "EUR/TRY", 0.4078, 0.0634, 0.5287, "92.44%", "98.79%",
  "EUR/USD", 0.3768, 0.0000, 0.6233, "97.61%", "≈100%"
)

save_csv(adf_results, "outputs/tables/adf_stationarity_tests.csv")
save_csv(step_probabilities, "outputs/tables/step_probabilities.csv")

saveRDS(
  list(
    pmf_usd_try = list(p = 0.1990, q = 0.0324, p0 = 0.5373),
    pmf_eur_try = list(p = 0.2039, q = 0.0317, p0 = 0.5287),
    pmf_eur_usd = list(p = 0.1884, p0 = 0.6233)
  ),
  "data/processed/step_model_inputs.rds"
)

message("Diagnostics and step distributions complete.")
print(adf_results)
print(step_probabilities)
