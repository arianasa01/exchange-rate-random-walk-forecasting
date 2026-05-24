# Combine all final dissertation forecast accuracy tables.

suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
})

source("R/functions.R")
ensure_project_dirs()

random_walk_results = readr::read_csv("outputs/tables/random_walk_accuracy.csv", show_col_types = FALSE)
arima_results = readr::read_csv("outputs/tables/arima_accuracy.csv", show_col_types = FALSE) |>
  dplyr::select(Pair, Model, RMSE_1m_21d, RMSE_6m_126d, RMSE_12m_252d)
garch_results = readr::read_csv("outputs/tables/garch_accuracy.csv", show_col_types = FALSE)
structural_results = readr::read_csv("outputs/tables/structural_eurusd_accuracy.csv", show_col_types = FALSE)

comparison = dplyr::bind_rows(
  random_walk_results,
  arima_results,
  garch_results,
  structural_results
) |>
  dplyr::arrange(Pair, Model)

save_csv(comparison, "outputs/tables/forecast_accuracy_comparison.csv")

message("Combined dissertation forecast accuracy table created.")
print(comparison)
