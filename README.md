# Maven Roasters — Sales & Operations Analysis

Interactive 3-tab business intelligence dashboard built in **IBM Cognos Analytics** to evaluate revenue performance, hourly operational demand, and product-level profitability across three New York City locations (Astoria, Hell's Kitchen, and Lower Manhattan).

## Business Context & Objectives
Maven Roasters needed visibility into daily transaction patterns and product mix performance across its three stores. This dashboard was designed to answer three core operational questions:
* **Financial Health:** How are revenue, order volume, and average ticket trending across locations?
* **Operational Efficiency:** Which days and hours generate peak traffic, and where do staffing bottlenecks occur?
* **Product Strategy:** Which categories drive top-line revenue versus high unit volume or high unit margins?

## Data Model & Calculated Metrics
* **Dataset Scope:** 149,116 transactional records representing $698,812.33 in total revenue and 214,470 units sold.
* **Custom Calculations:**
  * **Average Order Value (AOV):** `total(revenue) / count_distinct(transaction_id)` — Measures average spend per customer visit ($4.69 overall).
  * **Weighted Average Unit Price:** `total(revenue) / total(transaction_qty)` — Prevents pricing distortion across multi-unit orders ($3.26 overall vs. ~$21.02 for whole-bean coffee).
  * **Units per Order:** `total(transaction_qty) / count_distinct(transaction_id)` — Tracks basket size (1.44 items per transaction).
  * **Active SKUs:** `count_distinct(product_detail)` — Measures catalog breadth at the variant/size level (80 active items).

## Repository Structure
* `data/`: Raw transactional dataset (`maven_roasters_sales.csv`) containing 149,116 order line items across 3 locations.
* `sql/`: SQL validation queries (`kpi_validation_queries.sql`) used to audit dashboard aggregations, hourly traffic patterns, and category rankings before visualization.
* `images/`: High-resolution exports of the three IBM Cognos Analytics dashboard views.
## Dashboard Architecture

### Executive Overview
Consolidates high-level KPIs ($699K total revenue, 149K orders, 214K units sold, $4.69 AOV), monthly revenue growth, and store-by-store performance comparisons.
![Executive Overview](images/01_overview.png)

### Operations & Peak Hours
Maps transaction density across days of the week and operating hours using a sequential heatmap alongside daily revenue distribution to guide shift scheduling.
![Operations and Peak Hours](images/02_operations.png)

### Product Performance
Combines a category revenue treemap, a top-10 product ranking, and dynamic unit-level KPI cards that recalculate automatically when filtered by store location or product category.
![Product Performance](images/03_products.png)

## Key Findings & Recommendations
* **Morning Rush Concentration:** Transaction density peaks consistently between 8:00 AM and 10:00 AM on weekdays. Reallocating barista coverage to this two-hour window reduces queue times during peak demand.
* **Low Basket Size Opportunity:** With an average of 1.44 units per order, most visits consist of a single beverage. Bundling top-selling drinks (Barista Espresso, Brewed Chai Tea) with high-turnover bakery items (~$3.55 avg unit price) provides a direct lever to lift the $4.69 AOV.
* **High-Margin Cross-Selling:** Coffee beans generate the highest weighted unit price (~$21.02) despite lower unit volume, making checkout displays and weekend tastings effective ways to capture higher-margin retail sales.
