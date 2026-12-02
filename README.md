# Maven Roasters — Sales & Operations Analysis

Interactive 3-tab dashboard built in **IBM Cognos Analytics** to evaluate sales performance, peak operating hours, and product mix across three store locations (Astoria, Hell's Kitchen, and Lower Manhattan).

## Overview
* **Dataset:** 149,116 transactions ($698,812 total revenue; 214,470 units sold).
* **Tooling:** IBM Cognos Analytics (calculated fields, cross-filtering, custom color palette).
* **Focus:** Operational staffing optimization, average order value (AOV) growth, and SKU-level pricing analysis.

## Dashboard Views

### 1. Executive Overview
Tracks core financial KPIs ($699K revenue, 149K orders, 214K units, $4.69 AOV), monthly revenue trajectory, and store-level performance.
![Executive Overview](images/01_overview.png)

### 2. Operations & Peak Hours
Analyzes transaction density by day of week and hour of day to identify morning bottlenecks and weekday vs. weekend traffic patterns.
![Operations and Peak Hours](images/02_operations.png)

### 3. Product Performance
Breaks down revenue by product category, ranks the top 10 products, and dynamically calculates weighted average unit price ($3.26), units per order (1.44), and active SKUs (80) based on user filters.
![Product Performance](images/03_products.png)

## Key Findings & Recommendations
* **Morning Staffing:** Transaction volume peaks sharply between 8:00 AM and 10:00 AM on weekdays. Reallocating barista shifts to cover this window reduces queue times during peak demand.
* **Bundle Strategy:** Customers purchase an average of 1.44 items per transaction. Pairing high-volume beverages (Barista Espresso, Chai Tea) with bakery items (~$3.55 avg price) can lift the $4.69 AOV.
* **High-Margin Cross-Selling:** Coffee beans carry the highest weighted unit price (~$21.02) despite lower unit volume, making them ideal for point-of-sale displays during weekend traffic.
