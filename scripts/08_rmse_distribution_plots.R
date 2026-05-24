# RMSE distribution plot step.
# Final RMSE distribution figures are included in outputs/figures from the
# dissertation outputs. This script checks that the key files are present.

source("R/functions.R")
ensure_project_dirs()

expected_figures = c(
  "outputs/figures/rmse_usdtry_distribution.png",
  "outputs/figures/rmse_eurtry_distribution.png",
  "outputs/figures/rmse_eurusd_distribution.png"
)

missing_figures = expected_figures[!file.exists(expected_figures)]

if (length(missing_figures) > 0) {
  message("Some RMSE distribution figures are not present:")
  print(missing_figures)
} else {
  message("RMSE distribution figures are already available in outputs/figures.")
}
