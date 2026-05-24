# ARIMA benchmark results from the final submitted dissertation.

suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
})

source("R/functions.R")
ensure_project_dirs()

arima_results = tibble::tribble(
  ~Pair,    ~Model,  ~Final_ARIMA_Order, ~Chosen_By, ~RMSE_1m_21d, ~RMSE_6m_126d, ~RMSE_12m_252d,
  "USD/TRY", "ARIMA", "(5,1,0)", "BIC", 1.7704, 8.3949, 20.0670,
  "EUR/TRY", "ARIMA", "(5,1,0)", "BIC", 1.6526, 6.8705, 14.9130,
  "EUR/USD", "ARIMA", "(0,0,0)", "BIC", 1.2113, 2.1740, 2.3678
)

save_csv(arima_results, "outputs/tables/arima_accuracy.csv")

message("ARIMA dissertation results complete.")
print(arima_results)
