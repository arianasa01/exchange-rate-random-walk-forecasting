# EUR/USD structural model results from the final submitted dissertation.

suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
})

source("R/functions.R")
ensure_project_dirs()

structural_accuracy = tibble::tribble(
  ~Pair,    ~Model,       ~RMSE_1m_21d, ~RMSE_6m_126d, ~RMSE_12m_252d,
  "EUR/USD", "Structural", 1.6915,       2.2432,        2.8811
)

structural_coefficients = tibble::tribble(
  ~Regressor,                         ~Estimate,  ~Std_Error, ~t_value, ~p_value,
  "Intercept",                         -0.2007,    0.1937,    -1.036,   0.3013,
  "M2 growth differential",            -86.0326,   30.7548,   -2.797,   0.0056,
  "Industrial production differential", -1.4709,   10.5221,   -0.140,   0.8890,
  "CPI inflation differential",        -16.7881,   37.0341,   -0.453,   0.6508,
  "Short-rate level differential",      -0.1959,    0.1297,    -1.510,   0.1326
)

save_csv(structural_accuracy, "outputs/tables/structural_eurusd_accuracy.csv")
save_csv(structural_coefficients, "outputs/tables/structural_eurusd_coefficients.csv")

message("Structural EUR/USD dissertation results complete.")
print(structural_accuracy)
print(structural_coefficients)
