SELECT 
    COUNT(DISTINCT transaction_id) AS total_orders,
    SUM(transaction_qty) AS total_units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue) / COUNT(DISTINCT transaction_id), 2) AS avg_order_value
FROM transactions;


WITH monthly_metrics AS (
    SELECT 
        month_num,
        month_name,
        COUNT(DISTINCT transaction_id) AS total_orders,
        ROUND(SUM(revenue), 2) AS total_revenue,
        ROUND(SUM(revenue) / COUNT(DISTINCT transaction_id), 2) AS aov
    FROM transactions
    GROUP BY month_num, month_name
)
SELECT 
    month_num,
    month_name,
    total_orders,
    total_revenue,
    aov,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month_num)) 
        / LAG(total_revenue) OVER (ORDER BY month_num) * 100, 
    2) AS mom_revenue_growth_pct
FROM monthly_metrics
ORDER BY month_num;

WITH hourly_daily_sales AS (
    SELECT 
        DATE(transaction_date) AS sales_date,
        CASE 
            WHEN day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend'
            ELSE 'Weekday'
        END AS day_type,
        store_location,
        hour,
        COUNT(DISTINCT transaction_id) AS orders,
        SUM(revenue) AS revenue
    FROM transactions
    GROUP BY DATE(transaction_date), day_type, store_location, hour
)

SELECT 
    store_location,
    day_type,
    hour,
    ROUND(AVG(orders), 1) AS avg_orders_per_hour,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_hour
FROM hourly_daily_sales
GROUP BY store_location, day_type, hour
ORDER BY store_location, day_type, hour;


SELECT 
    product_category,
    product_type,
    SUM(transaction_qty) AS total_units_sold,
    ROUND(AVG(unit_price), 2) AS avg_unit_price,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(revenue) * 100.0 / (SELECT SUM(revenue) FROM transactions), 2) AS pct_total_revenue
FROM transactions
GROUP BY product_category, product_type
ORDER BY total_revenue DESC
LIMIT 10;



SELECT 
    product_category,
    product_type,
    SUM(transaction_qty) AS total_units_sold,
    ROUND(AVG(unit_price), 2) AS avg_unit_price,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM transactions
GROUP BY product_category, product_type
ORDER BY total_revenue ASC
LIMIT 10;
