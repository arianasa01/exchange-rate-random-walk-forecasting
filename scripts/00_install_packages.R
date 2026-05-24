# Run once if the required packages are not installed.

packages = c(
  "readr",
  "dplyr",
  "tidyr",
  "lubridate",
  "ggplot2",
  "tseries",
  "forecast",
  "reshape2",
  "stringr"
)

installed = rownames(installed.packages())
missing = packages[!packages %in% installed]

if (length(missing) > 0) {
  install.packages(missing)
} else {
  message("All required packages are already installed.")
}
