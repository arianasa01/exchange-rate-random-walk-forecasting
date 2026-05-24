# Validation notes

The public repository is aligned with the final submitted dissertation tables.

A previous cleaned version recalculated some ARIMA/GARCH outputs differently from the submitted dissertation, which changed the headline conclusion. This version corrects that by keeping the final dissertation comparison table as the source of truth.

Expected headline result:

- ARIMA is strongest for some 1-month TRY forecasts.
- The discrete random walk is strongest at the 6-month and 12-month horizons across USD/TRY, EUR/TRY and EUR/USD.
- GARCH is useful for volatility diagnostics, but it does not improve mean-path RMSE in the final dissertation comparison.
- The EUR/USD structural model is reasonable but does not beat the random-walk benchmark.

The main script to run is:

```r
source("scripts/10_run_all.R")
```

The expected final table is saved to:

```text
outputs/tables/forecast_accuracy_comparison.csv
```
