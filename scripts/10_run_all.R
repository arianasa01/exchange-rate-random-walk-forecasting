# Run the full public dissertation workflow.

source("scripts/01_data_preparation.R")
source("scripts/02_diagnostics_and_steps.R")
source("scripts/03_random_walk_models.R")
source("scripts/04_arima_models.R")
source("scripts/05_garch_models.R")
source("scripts/06_structural_eurusd_model.R")
source("scripts/07_forecast_visualisations.R")
source("scripts/08_rmse_distribution_plots.R")
source("scripts/09_combine_results.R")

message("Full exchange-rate random-walk dissertation workflow completed.")
