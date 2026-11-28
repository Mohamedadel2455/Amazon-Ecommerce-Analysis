# Amazon E-Commerce Data Analysis

## Project Overview

This project explores a one-million-row e-commerce dataset using **SQL
Server** and **Power BI**. The analysis focuses on sales performance,
customer and product distribution, seller activity, and order returns.

The goal is to turn raw transaction data into useful findings through
data quality checks, SQL analysis, and an interactive Power BI
dashboard.

> **Dataset note:** The dataset is synthetic and is used for learning
> and portfolio purposes. It is not official Amazon data, and the
> findings should not be interpreted as representing Amazon's actual
> business performance.

## Dataset

-   **Rows:** 1,000,000
-   **Columns:** 20
-   **Date range:** March 31, 2024 -- March 31, 2026
-   **Main fields:** product category, brand, price, discount, final
    price, ratings, seller details, purchase date, shipping time,
    location, payment method, and return status.

## Tools Used

-   **SQL Server:** Data inspection, quality checks, aggregation, and
    analysis.
-   **Power BI:** KPI measures, interactive visuals, and dashboard
    development.

## Analysis Workflow

1.  Inspected the dataset structure and reviewed sample records.
2.  Checked for duplicate rows and missing values.
3.  Reviewed value ranges and consistency across key fields.
4.  Analyzed order and sales distributions across categories, brands,
    locations, and months.
5.  Investigated return rates by category, location, payment method,
    device, brand, seller, rating, price, and shipping time.
6.  Built a Power BI dashboard to present the main metrics and findings.

## Business Questions

-   How are sales distributed across product categories, brands, and
    locations?
-   How do sales and order volumes change over time?
-   Which categories and locations have higher return rates?
-   Are return rates different across payment methods and devices?
-   How are product ratings and shipping times associated with returns?
-   Which sellers have the highest return rates when considering sellers
    with at least 50 orders?

## Key Findings

### Sales

-   **Electronics** generated the highest sales among the categories in
    the dataset.
-   Sales were distributed almost evenly across the five locations.
-   Brand sales were relatively close to one another.
-   Monthly sales were broadly consistent across the complete months in
    the dataset. March 2024 contains only one day of data and should not
    be compared directly with full months.

### Returns

-   The overall return rate was approximately **11.60%**.
-   **Beauty** had the highest return rate among categories, at
    approximately **11.76%**.
-   **Hyderabad** and **Chennai** had the highest location return rates,
    at approximately **12.23%** and **12.22%**.
-   Orders in the **Low rating** group had a return rate of
    approximately **31.11%**.
-   Orders with a shipping time of **6 days** had a return rate of
    approximately **20.67%**.
-   Return rates across payment methods, devices, and brands were
    relatively similar.

These results show associations within this dataset; they do not
establish that a particular factor caused an order to be returned.

## Data Quality Notes

-   No missing values were found in the inspected columns.
-   No fully duplicated rows were found.
-   The final price did not exactly match the simple
    price-after-discount calculation for many records. The difference
    was reviewed using a small tolerance and summarized in the SQL
    analysis. The original values were not changed.

## Power BI Dashboard

The dashboard brings together sales and returns KPIs, category and brand
comparisons, monthly sales, location analysis, and return-rate
breakdowns.

**Dashboard screenshot:** Add your exported dashboard image to this
repository and update the image path below.

``` markdown
![Amazon E-Commerce Sales and Returns Dashboard](Amazon_Ecommerce.png)
```

## Repository Contents

-   `Amazon_Ecommerce_Analysis.sql` --- SQL queries used for data
    inspection, quality checks, and analysis.
-   `Amazon Dashboard.pbix` --- Power BI dashboard file (add this file
    if you want to share the editable report).
-   `images/amazon-dashboard.png` --- Dashboard screenshot (add this
    image after creating the folder).

## Limitations

-   The dataset is synthetic, not official Amazon data.
-   Results describe only the records in this dataset.
-   Some distributions and patterns may reflect how the synthetic data
    was generated.
-   The analysis identifies relationships and differences, not causal
    effects.

## Author

Created as a data analytics portfolio project using SQL Server and Power
BI.
