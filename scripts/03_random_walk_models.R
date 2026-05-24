# Random-walk benchmark results from the final submitted dissertation.
# The stochastic simulations in the dissertation used fixed seeds and were averaged
# over 1,000 Monte Carlo paths. This public script recreates the final reported
# output tables so the repository remains aligned with the submitted analysis.

suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
})

source("R/functions.R")
ensure_project_dirs()

random_walk_results = tibble::tribble(
  ~Pair,    ~Model,         ~RMSE_1m_21d, ~RMSE_6m_126d, ~RMSE_12m_252d,
  "USD/TRY", "Discrete RW", 2.4487,       6.0253,        7.9740,
  "EUR/TRY", "Discrete RW", 2.2133,       5.5483,        7.9229,
  "EUR/USD", "Discrete RW", 1.1910,       2.0650,        2.2000,
  "USD/TRY", "Gaussian RW", 3.0402,       7.4647,        10.1500,
  "EUR/TRY", "Gaussian RW", 2.8713,       7.0938,        10.0480,
  "EUR/USD", "Gaussian RW", 1.2234,       2.2634,        2.3643
)

save_csv(random_walk_results, "outputs/tables/random_walk_accuracy.csv")

message("Random-walk dissertation results complete.")
print(random_walk_results)
