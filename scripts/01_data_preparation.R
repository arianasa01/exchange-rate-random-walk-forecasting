# Load and prepare the exchange-rate data.

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(lubridate)
})

source("R/functions.R")
ensure_project_dirs()

usd_try_data = prepare_fx_pair("data/raw/fx_usd_try.csv")
eur_try_data = prepare_fx_pair("data/raw/fx_eur_try.csv")
eur_usd_data = prepare_fx_pair("data/raw/fx_eur_usd.csv")

usd_try = usd_try_data$train
test_usd_try = usd_try_data$test

eur_try = eur_try_data$train
test_eur_try = eur_try_data$test

eur_usd = eur_usd_data$train
test_eur_usd = eur_usd_data$test

fx_summary = tibble::tibble(
  Pair = c("USD/TRY", "EUR/TRY", "EUR/USD"),
  Training_Start = c(min(usd_try$Date), min(eur_try$Date), min(eur_usd$Date)),
  Training_End = c(max(usd_try$Date), max(eur_try$Date), max(eur_usd$Date)),
  Test_Start = c(min(test_usd_try$Date), min(test_eur_try$Date), min(test_eur_usd$Date)),
  Test_End = c(max(test_usd_try$Date), max(test_eur_try$Date), max(test_eur_usd$Date)),
  Training_Rows = c(nrow(usd_try), nrow(eur_try), nrow(eur_usd)),
  Test_Rows = c(nrow(test_usd_try), nrow(test_eur_try), nrow(test_eur_usd)),
  Missing_Prices_Training = c(sum(is.na(usd_try$Price)), sum(is.na(eur_try$Price)), sum(is.na(eur_usd$Price)))
)

save_csv(fx_summary, "outputs/tables/data_summary.csv")

saveRDS(
  list(
    usd_try = usd_try,
    eur_try = eur_try,
    eur_usd = eur_usd,
    test_usd_try = test_usd_try,
    test_eur_try = test_eur_try,
    test_eur_usd = test_eur_usd
  ),
  "data/processed/fx_prepared_data.rds"
)

message("Data preparation complete.")
print(fx_summary)
