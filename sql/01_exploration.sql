-- 01: Initial data exploration
-- Run in pgAdmin Query Tool while connected to sales_analysis.

-- 1. Confirm the active database
SELECT current_database();

-- 2. List project tables
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- 3. Count rows in all three tables
SELECT 'orders' AS table_name, COUNT(*) AS total_rows FROM orders
UNION ALL
SELECT 'returns', COUNT(*) FROM returns
UNION ALL
SELECT 'people', COUNT(*) FROM people;

-- 4. Preview records
SELECT * FROM orders LIMIT 10;
SELECT * FROM returns LIMIT 10;
SELECT * FROM people;

-- 5. Overall orders-table shape
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders;

-- 6. Product records and unique products by category
SELECT
    category,
    COUNT(*) AS product_records,
    COUNT(DISTINCT product_id) AS unique_products
FROM orders
GROUP BY category
ORDER BY product_records DESC;

-- 7. Distinct orders and product records by region
SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_records
FROM orders
GROUP BY region
ORDER BY total_orders DESC;

-- 8. Overall sales, profit and average sales per product-level row
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(sales), 2) AS average_record_sales
FROM orders;
