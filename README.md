# Maven Roasters — Sales & Operations Analysis

An interactive, 3-tab Business Intelligence dashboard developed using **IBM Cognos Analytics** to analyze sales performance, operational demand patterns, and product performance across three New York City locations: Astoria, Hell's Kitchen, and Lower Manhattan.

## Business Context & Objectives

Maven Roasters needed better visibility into its sales performance and customer purchasing patterns across its three locations.

This project was designed to answer three main business questions:

- **Financial Performance:** How do revenue, transaction volume, and average order value compare across locations and over time?
- **Operational Demand:** Which days and hours experience the highest transaction density, and how does demand vary between locations?
- **Product Performance:** Which product categories and individual products contribute most to revenue and sales volume?

## Dataset & Scope

- **Records:** 149,116 transactional records.
- **Total Revenue:** $698,812.33.
- **Total Units Sold:** 214,470.
- **Locations:** Astoria, Hell's Kitchen, and Lower Manhattan.
- **Product Catalog:** 80 distinct product variants (SKUs) sold.

The dataset contains transaction-level information, including product details, transaction quantities, timestamps, and store locations.

## Tools & Technologies

- **IBM Cognos Analytics:** Dashboard development, interactive visualizations, calculated KPIs, and data exploration.
- **SQL:** Data validation, aggregation, and independent verification of analytical results.
- **CSV:** Source dataset and data preparation.

## Data Model & Calculated Metrics

Several calculated metrics were developed to provide a consistent view of business performance.

| Metric | Calculation | Overall Result |
|---|---|---:|
| Average Order Value (AOV) | Total Revenue / Distinct Transactions | $4.69 |
| Weighted Average Unit Price | Total Revenue / Total Units Sold | $3.26 |
| Units per Order | Total Units Sold / Distinct Transactions | 1.44 |
| Active SKUs | Distinct Product Details | 80 |

**Additional metric considerations:**

- AOV measures average revenue per transaction, rather than profit per customer.
- Weighted Average Unit Price accounts for differences in quantities sold across products.
- Active SKUs represent distinct product variants observed in the transaction data.

## Repository Structure

```text
maven-roasters-cognos-dashboard/
│
├── data/
│   └── coffee shop.csv
│
├── sql/
│   └── Analysis.sql
│
├── images/
│   ├── 01_overview.png
│   ├── 02_operations.png
│   └── 03_products.png
│
└── README.md
```

## Dashboard Architecture

The dashboard is organized into three analytical views, each addressing a different aspect of business performance.

### 1. Executive Overview

Provides a consolidated view of the company's financial performance through high-level KPIs, monthly revenue trends, and store-level comparisons.

Key indicators include:

- Total Revenue: approximately $699K.
- Transaction Volume: approximately 149K records.
- Units Sold: 214K.
- Average Order Value: $4.69.

![Executive Overview](images/01_overview.png)

### 2. Operations & Peak Hours

Explores transaction density across weekdays and operating hours using a heatmap, alongside daily revenue distribution.

The objective is to identify recurring demand patterns, understand peak business hours, and highlight periods that may require closer operational attention.

![Operations and Peak Hours](images/02_operations.png)

### 3. Product Performance

Evaluates product performance through a category revenue treemap, a top-10 product ranking, and dynamic KPI cards.

The visualizations allow users to explore:

- Revenue contribution by product category.
- Best-performing products.
- Differences between sales volume and unit price.
- Product performance across locations and categories.

The dashboard supports interactive filtering by store location and product category.

![Product Performance](images/03_products.png)

## Key Findings & Business Recommendations

### 1. Morning Demand Concentration

Transaction density is consistently higher between 8:00 AM and 10:00 AM on weekdays.

**Business implication:** This recurring demand pattern could help management review staffing schedules and allocate resources more effectively during peak periods.

### 2. Average Basket Size

The average transaction contains 1.44 units, indicating an opportunity to investigate purchasing patterns and potential product combinations.

**Business implication:** Bundling popular beverages with bakery products could be tested as a strategy to increase average order value.

### 3. Product Revenue Opportunities

Whole-bean coffee products show a higher weighted average unit price (approximately $21.02) compared with the overall weighted average unit price of $3.26.

**Business implication:** Retail coffee products could represent an opportunity for additional revenue through targeted promotions, product placement, and in-store recommendations.

These findings identify potential business opportunities rather than proving causal relationships or profitability improvements.

## SQL Validation

SQL queries were used to independently validate key dashboard calculations and analytical results.

The validation process covered:

- Revenue and transaction aggregations.
- Hourly transaction patterns.
- Product category rankings.
- Sales performance comparisons.

The queries are available in [`sql/Analysis.sql`](sql/Analysis.sql).

## Limitations & Assumptions

The analysis is based exclusively on the available transactional dataset. Several business questions would require additional information to reach stronger conclusions.

- **Profitability:** Product cost data is unavailable, so gross profit and profit margins cannot be calculated.
- **Staffing Efficiency:** Employee schedules and staffing levels are not included, preventing direct measurement of staffing efficiency.
- **Customer Experience:** Waiting times and customer satisfaction data are unavailable.
- **Cross-Selling:** Product combinations and purchasing associations would require additional basket-level analysis.

These limitations were considered when translating analytical findings into business recommendations.

## Project Structure & Reproducibility

The repository includes the source transactional dataset, SQL validation queries, and exported dashboard visualizations.

The dashboard was developed in IBM Cognos Analytics, with SQL used as an independent validation tool.


