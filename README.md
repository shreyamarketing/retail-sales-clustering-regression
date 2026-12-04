# Retail Store Sales Analysis (R)

Three-part team project for BIS 471 (Advanced Business Analytics), Illinois State University. Data collection, data cleaning and exploration, then clustering and prediction on retail transaction data.

**Data:** [Retail Store Sales: Dirty for Data Cleaning](https://www.kaggle.com/datasets/ahmedmohamed2003/retail-store-sales-dirty-for-data-cleaning) (Kaggle, Mohamed, 2024): 12,575 transactions, 11 variables, with deliberately missing and inconsistent values. A copy is included as `Dataset_retail_store_sales_1.xlsx`.

## Part 1: Data Collection and Variable Classification
Selected the dataset and classified each variable by type and measurement scale (nominal, interval, ratio).

## Part 2: Preliminary Data Analysis (`part-2-preliminary-analysis/`)
- **Cleaning:** found 5,116 rows with at least one missing value. Used median imputation for price, quantity and total spent, and recoded missing categories as "Unknown", so all 12,575 records were kept.
- **Transformation:** binned total spent into Low, Medium and High groups, extracted months, and created an online/in-store dummy variable.
- **Findings:**
  - Average transaction was **$128.64** (median $108.50), with a right-skewed distribution.
  - Quantity and total spent are strongly correlated (**r = 0.71**).
  - Online and in-store purchases were about equal (6,354 vs. 6,221), and January had the most transactions (1,361).
- **Visualizations:** histogram, box plot, bar charts, scatter plot with trend line, bubble chart, line chart and heatmap.

## Part 3: Clustering and Predictive Analytics (`part-3-clustering-and-prediction/`)
- **Prep:** removed rows with missing values (11,362 transactions remained) and standardized the variables.
- **Clustering:** K-means (k = 2) on price per unit, quantity, online/in-store and weekday/weekend. The two clusters differed **only by weekday vs. weekend**. Price, quantity, spend and channel mix were nearly identical.
- **Prediction:** multiple linear regression on the 8,084 weekday transactions (70/30 split). **Quantity** was the only significant driver of spend (**+$23.63 per additional unit**, p < 0.001). **R² = 0.50, test RMSE = $65.81.**

![Retail transaction clusters](part-3-clustering-and-prediction/cluster%20analysis%20plot.png)

![Actual vs. predicted spending](part-3-clustering-and-prediction/Predictive%20analysis%20plot.png)

## Limitations
- The clustering split on a single binary variable, so the segments are not behaviorally distinct.
- The weekend variable was constant in the regression sample, so it could not be estimated.
- Part 2 imputed missing values with medians, while Part 3 dropped incomplete rows.

## Tools
R, RStudio, K-Means, Multiple Linear Regression

## Author
Shreya Pokharel | MS Marketing Analytics, Illinois State University
Completed as part of a 3-person team project.
[LinkedIn](https://www.linkedin.com/in/shreyamarketing)
