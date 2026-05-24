# Forecast visualisation step.
# The repository already includes the final dissertation figures in outputs/figures.
# This script keeps the workflow complete without regenerating stochastic example
# paths that can change visually from run to run.

source("R/functions.R")
ensure_project_dirs()

expected_figures = c(
  "outputs/figures/usdtry_actual_vs_predicted_12m.png",
  "outputs/figures/eurtry_actual_vs_predicted_12m.png",
  "outputs/figures/eurusd_actual_vs_predicted_12m.png"
)

missing_figures = expected_figures[!file.exists(expected_figures)]

if (length(missing_figures) > 0) {
  message("Some final forecast figures are not present:")
  print(missing_figures)
} else {
  message("Forecast visualisations are already available in outputs/figures.")
}
