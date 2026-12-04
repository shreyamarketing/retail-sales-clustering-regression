# Retail Sales Analysis: K-Means Clustering & Multiple Linear Regression (R)

Team project for BIS 471 (Advanced Business Analytics), Illinois State University. Customer segmentation and spend prediction on retail transaction data.

## Business Questions
- Do distinct customer or transaction segments exist in the data?
- Which factors drive how much a customer spends per transaction?

## Data
`Dataset_retail_store_sales_1.xlsx`: 12,575 transactions and 11 variables. The R script reads the data as `retail_store_sales.csv`, so save the sheet as a CSV with that name in your working directory before running it.

## Methods
- **Data prep:** removed rows with missing values (11,362 of 12,575 transactions remained) and standardized the numeric variables (z-scores)
- **Clustering:** K-means (k = 2, nstart = 25) on price per unit, quantity, online/in-store, and weekday/weekend
- **Prediction:** multiple linear regression on the 8,084 weekday transactions (70/30 train-test split)

## Key Findings
- The two clusters differed **only by weekday vs. weekend**. Spend, price, quantity, and channel mix were nearly identical across clusters.
- **Quantity** was the only significant driver of spend (**+$23.63 per additional unit**, p < 0.001).
- The model explains about half of the variation in spend (**R² = 0.50**, test **RMSE = $65.81**).

## Cluster Plot
![Retail transaction clusters](cluster%20analysis%20plot.png)

## Actual vs. Predicted Spending
![Actual vs. predicted spending](Predictive%20analysis%20plot.png)

## Limitations
- The clustering split on a single binary variable, so the segments are not behaviorally distinct.
- The weekend variable was constant in the regression sample, so it could not be estimated.
- Price per unit was excluded from the regression because total spend is price times quantity.

## Files
- `Project Part 3 final.r`: R code
- `Project Part 3 R code output.txt`: console output

## Tools
R, RStudio, K-Means, Multiple Linear Regression

## Author
Shreya Pokharel | MS Marketing Analytics, Illinois State University
Completed as part of a 3-person team project.
[LinkedIn](https://www.linkedin.com/in/shreyamarketing)
