-- SQLite-compatible queries
-- First import data/ecommerce_sales.csv into a table named sales.

-- 1. Overall KPIs
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(unit_price * quantity * (1 - discount_pct)), 2) AS total_revenue,
    ROUND(AVG(unit_price * quantity * (1 - discount_pct)), 2) AS average_order_value
FROM sales;

-- 2. Revenue by month
SELECT
    substr(order_date, 1, 7) AS order_month,
    ROUND(SUM(unit_price * quantity * (1 - discount_pct)), 2) AS revenue
FROM sales
GROUP BY order_month
ORDER BY order_month;

-- 3. Revenue by category
SELECT
    category,
    ROUND(SUM(unit_price * quantity * (1 - discount_pct)), 2) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- 4. Top 10 products
SELECT
    product,
    SUM(quantity) AS units_sold,
    ROUND(SUM(unit_price * quantity * (1 - discount_pct)), 2) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 10;

-- 5. Revenue by state
SELECT
    state,
    ROUND(SUM(unit_price * quantity * (1 - discount_pct)), 2) AS revenue
FROM sales
GROUP BY state
ORDER BY revenue DESC;

-- 6. Monthly customer activity
SELECT
    substr(order_date, 1, 7) AS order_month,
    COUNT(DISTINCT customer_id) AS active_customers
FROM sales
GROUP BY order_month
ORDER BY order_month;
