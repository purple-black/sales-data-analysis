-- 02: Data-quality checks

-- 1. Check missing values in important orders columns
SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(order_id) AS missing_order_ids,
    COUNT(*) - COUNT(order_date) AS missing_order_dates,
    COUNT(*) - COUNT(customer_id) AS missing_customer_ids,
    COUNT(*) - COUNT(sales) AS missing_sales,
    COUNT(*) - COUNT(profit) AS missing_profit
FROM orders;

-- 2. Check row_id uniqueness
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids
FROM orders;

-- 3. Compare distinct orders with product-level records
SELECT
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) AS total_order_records
FROM orders;

-- 4. Find order IDs appearing on multiple product rows.
-- Repeated order IDs are expected when an order contains multiple products;
-- this query is not, by itself, proof of duplicate data.
SELECT
    order_id,
    COUNT(*) AS occurrence_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC
LIMIT 10;

-- 5. Check returns table row count and unique order IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM returns;

-- 6. Check people table row count and unique regions
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT region) AS unique_regions
FROM people;
