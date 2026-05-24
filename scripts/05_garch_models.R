# GARCH benchmark results from the final submitted dissertation.
# GARCH is included as a benchmark for conditional volatility modelling.
# The final dissertation compared its mean-path forecasts against the random-walk
# and ARIMA forecasts on the same scaled-log RMSE target.

suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
})

source("R/functions.R")
ensure_project_dirs()

garch_results = tibble::tribble(
  ~Pair,    ~Model,  ~RMSE_1m_21d, ~RMSE_6m_126d, ~RMSE_12m_252d,
  "USD/TRY", "GARCH", 2.0969, 6.8486, 9.6715,
  "EUR/TRY", "GARCH", 2.2086, 6.6619, 9.8564,
  "EUR/USD", "GARCH", 1.7769, 4.0208, 5.5454
)

garch_diagnostics = tibble::tribble(
  ~Pair,    ~Mean_ARMA,  ~Variance,      ~Innovations, ~Persistence, ~Ljung_Box_Residuals_P, ~Ljung_Box_Squared_Residuals_P,
  "USD/TRY", "ARMA(1,3)", "sGARCH(1,1)", "Student-t", 0.984, 0.025, 0.956,
  "EUR/TRY", "ARMA(1,3)", "sGARCH(1,1)", "Student-t", 0.942, 0.167, 0.693,
  "EUR/USD", "ARMA(0,0)", "sGARCH(1,1)", "Student-t", 0.996, 0.519, 0.563
)

save_csv(garch_results, "outputs/tables/garch_accuracy.csv")
save_csv(garch_diagnostics, "outputs/tables/garch_diagnostics.csv")

message("GARCH dissertation results complete.")
print(garch_results)
print(garch_diagnostics)
