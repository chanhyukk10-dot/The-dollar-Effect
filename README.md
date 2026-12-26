# The Dollar Effect
### Exchange Rates, Economic Conditions & U.S. Tourism Demand

## Project Overview

This project investigates how exchange rates, inflation, consumer confidence, and online travel search interest relate to U.S. inbound tourism demand.

Using SQL, Python, and Power BI, I analyzed monthly visitor arrivals from **South Korea, Japan, Brazil, and the United Kingdom** between 2018 and 2025.

**Main Research Question:**

Can economic indicators improve tourism demand forecasts compared with a simple historical baseline?

## Tools & Technologies

- **SQL (MySQL):** Data exploration, joining tables, and calculating year-over-year changes.
- **Python:** Pandas, correlation analysis, linear regression, and forecasting evaluation.
- **Power BI:** Interactive dashboards and data visualization.
- **Google Colab:** Python development and experimentation.

## Key Findings

**1. Exchange Rate Relationships Differ Across Countries**

Exchange rate changes showed different correlations with U.S. visitor growth across the four markets.

**2. Consumer Confidence Is Associated with Tourism Demand**

Consumer confidence changes showed strong positive correlations with visitor growth in Japan and Brazil during 2024–2025.

**3. More Complex Models Are Not Always Better**

A simple forecast using the previous year's same-month visitors often performed better than models incorporating additional economic indicators.

**4. Model Performance Depends on the Training Period**

Results varied substantially depending on whether models were trained on post-pandemic recovery years or more recent data.

## Business Applications

The findings can inform:

- **Demand Planning:** Establishing historical benchmarks for tourism demand.
- **Marketing Strategy:** Monitoring different economic conditions across source markets.
- **Operational Planning:** Supporting staffing and capacity decisions.
- **Risk Management:** Evaluating forecast reliability before using predictions in business decisions.

## Limitations

The forecasting experiments are exploratory. Models used different training periods, and the 2025 evaluation data informed some subsequent modeling decisions. Observed correlations do not establish causation.

## Next Steps

- Publish the Power BI dashboard screenshots.
- Organize and document Python and SQL code.
- Prepare a final business recommendations report.

## Project Files

- [Python Analysis Notebook](01_fx_tourism_correlation.ipynb)
- [SQL Analysis Queries](tourism_analysis.sql)


## Power BI Dashboard

### Page 1 — Tourism Overview
![Tourism Overview](01_tourism_overview.png)

### Page 2 — Economic Analysis
![Economic Analysis](02_economic_analysis.png)

### Page 3 — Forecasting Results
![Forecasting Results](03_forecasting_results.png)
