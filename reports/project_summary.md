# Project Summary: Random Walk Model for Exchange Rate Forecasting

This project studies exchange-rate forecasting for USD/TRY, EUR/TRY and EUR/USD. The work was developed from an MSc dissertation and then cleaned into a public GitHub portfolio project.

The project uses daily exchange-rate data from 2006 to 2024. Data before 2024 is used for model training, while 2024 is used as a hold-out test year. The modelling is performed on scaled log prices, defined as `X = 100 * log(price)`, so that one unit is roughly comparable to a one percent movement in the exchange-rate level.

The main focus is on testing whether simple random-walk benchmarks can compete with more complex models. Two random-walk versions are used. The first is a Gaussian random walk, where shocks are drawn from a normal distribution using training volatility. The second is a discrete-step random walk, where daily movements are fitted from the empirical step distribution of the training data.

The project also compares the random-walk models with ARIMA and GARCH models. For EUR/USD, a monthly structural model is also included using macroeconomic differences between the Euro area and the United States, including money growth, industrial production, CPI and short-term interest rates.

The main finding is that the discrete random walk is highly competitive, especially at 6-month and 12-month horizons. ARIMA performs well at the 1-month horizon for TRY pairs, but its advantage fades over longer horizons. GARCH is useful for modelling volatility behaviour, but it does not improve the mean-path forecast accuracy in this project.

The project demonstrates R programming, financial time-series modelling, Monte Carlo simulation, model comparison and reproducible analysis.
