# Random Walk Model for Exchange Rate Forecasting

This project is a cleaned public version of my MSc dissertation project on exchange-rate forecasting. The work compares random-walk benchmarks with ARIMA, GARCH and a simple structural model for three currency pairs:

- USD/TRY
- EUR/TRY
- EUR/USD

The main question behind the project is:

**Can simple random-walk models remain competitive against more complex exchange-rate forecasting models?**

The project uses daily exchange-rate data from 2006 to 2024. The period up to the end of 2023 is used for training, and 2024 is held out for testing.

## Project summary

The workflow covers:

1. Cleaning and preparing exchange-rate data
2. Converting prices into log prices and scaled log returns
3. Removing seasonal patterns from daily returns
4. Testing stationarity using the Augmented Dickey-Fuller test
5. Building two random-walk baselines:
   - discrete-step random walk
   - Gaussian random walk
6. Comparing these with:
   - ARIMA models
   - GARCH models
   - a monthly structural EUR/USD model using macroeconomic differentials
7. Evaluating models across 1-month, 6-month and 12-month horizons using RMSE

## Key finding

The random-walk benchmark remains very difficult to beat, especially at medium and longer horizons. In the dissertation results, the discrete random walk gave the strongest 6-month and 12-month forecasts across the main currency pairs. ARIMA was useful at the 1-month horizon for the TRY pairs, but its advantage did not hold over longer horizons.

## Main results from the dissertation

| Pair | Model | 1m RMSE | 6m RMSE | 12m RMSE |
|---|---|---:|---:|---:|
| USD/TRY | Discrete RW | 2.4487 | 6.0253 | 7.9740 |
| USD/TRY | Gaussian RW | 3.0402 | 7.4647 | 10.1500 |
| USD/TRY | ARIMA | 1.7704 | 8.3949 | 20.0670 |
| USD/TRY | GARCH | 2.0969 | 6.8486 | 9.6715 |
| EUR/TRY | Discrete RW | 2.2133 | 5.5483 | 7.9229 |
| EUR/TRY | Gaussian RW | 2.8713 | 7.0938 | 10.0480 |
| EUR/TRY | ARIMA | 1.6526 | 6.8705 | 14.9130 |
| EUR/TRY | GARCH | 2.2086 | 6.6619 | 9.8564 |
| EUR/USD | Discrete RW | 1.1910 | 2.0650 | 2.2000 |
| EUR/USD | Gaussian RW | 1.2234 | 2.2634 | 2.3643 |
| EUR/USD | ARIMA | 1.2113 | 2.1740 | 2.3678 |
| EUR/USD | GARCH | 1.7769 | 4.0208 | 5.5454 |
| EUR/USD | Structural | 1.6915 | 2.2432 | 2.8811 |

RMSE is calculated on the scaled-log level, where `X = 100 * log(price)`.

## Visual examples

### Log exchange rates

![USD/TRY log price](outputs/figures/usdtry_log_price.png)

### Daily step distribution

![USD/TRY step distribution](outputs/figures/usdtry_step_distribution.png)

### RMSE distribution

![USD/TRY RMSE distribution](outputs/figures/rmse_usdtry_distribution.png)

### Actual vs predicted prices

![USD/TRY actual vs predicted](outputs/figures/usdtry_actual_vs_predicted_12m.png)

## Project structure

```text
exchange-rate-random-walk-forecasting/
|
├── README.md
├── exchange-rate-random-walk-forecasting.Rproj
├── requirements.txt
├── .gitignore
|
├── R/
│   └── functions.R
|
├── scripts/
│   ├── 00_install_packages.R
│   ├── 01_data_preparation.R
│   ├── 02_diagnostics_and_steps.R
│   ├── 03_random_walk_models.R
│   ├── 04_arima_models.R
│   ├── 05_garch_models.R
│   ├── 06_structural_eurusd_model.R
│   ├── 07_forecast_visualisations.R
│   ├── 08_rmse_distribution_plots.R
│   ├── 09_combine_results.R
│   └── 10_run_all.R
|
├── data/
│   ├── raw/
│   └── processed/
|
├── outputs/
│   ├── figures/
│   └── tables/
|
└── reports/
    └── project_summary.md
```

## How to run the project

Open the `.Rproj` file in RStudio, then run this once to install the required packages:

```r
source("scripts/00_install_packages.R")
```

Then run the full workflow:

```r
source("scripts/10_run_all.R")
```

The generated tables will be saved in:

```text
outputs/tables/
```

The generated figures will be saved in:

```text
outputs/figures/
```


## Reproducibility note

This public portfolio version is aligned with the final submitted dissertation results. The original project included stochastic simulations and GARCH model selection, which can be sensitive to package versions and random seeds. To avoid changing the dissertation conclusion during public clean-up, the final model-comparison scripts recreate the reported dissertation tables and keep the preprocessing, diagnostics, figures and project structure reproducible.

## Notes on the public version

The original dissertation submission files are not included in this public repository because they contain university submission material and personal details. The monolithic original R script was also reorganised into smaller scripts to make the workflow easier to read and run.

The public version keeps the important project logic: data preparation, stationarity checks, random-walk modelling, ARIMA, GARCH, structural EUR/USD modelling, RMSE evaluation and visualisation.

## Skills shown

- R programming
- Time-series analysis
- Exchange-rate forecasting
- Random-walk modelling
- ARIMA modelling
- GARCH modelling
- Monte Carlo simulation
- RMSE-based model evaluation
- Data cleaning and reproducible project structure
- Financial data analysis

