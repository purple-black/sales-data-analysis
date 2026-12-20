-- 04: JOINs, returns and regional-manager analysis

-- 1. LEFT JOIN orders to returns: inspect product-level rows
SELECT
    o.order_id,
    o.customer_name,
    o.product_name,
    o.sales,
    r.returned
FROM orders o
LEFT JOIN returns r
    ON o.order_id = r.order_id
LIMIT 20;

-- 2. Count distinct orders and distinct returned orders
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders
FROM orders o
LEFT JOIN returns r
    ON o.order_id = r.order_id;

-- 3. Join orders to regional managers
SELECT
    o.order_id,
    o.region,
    p.regional_manager,
    o.sales,
    o.profit
FROM orders o
LEFT JOIN people p
    ON o.region = p.region
LIMIT 20;

-- 4. Classify orders as Returned or Not Returned
SELECT
    CASE
        WHEN r.order_id IS NOT NULL THEN 'Returned'
        ELSE 'Not Returned'
    END AS return_status,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
LEFT JOIN returns r
    ON o.order_id = r.order_id
GROUP BY
    CASE
        WHEN r.order_id IS NOT NULL THEN 'Returned'
        ELSE 'Not Returned'
    END;

-- 5. Overall return rate
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)::NUMERIC
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_percentage
FROM orders o
LEFT JOIN returns r
    ON o.order_id = r.order_id;

-- 6. Return rate by category.
-- Note: one order can contain more than one category, so category counts
-- can overlap and should not be summed to obtain overall unique orders.
SELECT
    o.category,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT r.order_id) AS returned_orders,
    ROUND(
        COUNT(DISTINCT r.order_id)::NUMERIC
        / NULLIF(COUNT(DISTINCT o.order_id), 0) * 100,
        2
    ) AS return_rate_percentage
FROM orders o
LEFT JOIN returns r
    ON o.order_id = r.order_id
GROUP BY o.category
ORDER BY return_rate_percentage DESC;

-- 7. Regional-manager performance
SELECT
    p.regional_manager,
    o.region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(o.sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o
LEFT JOIN people p
    ON o.region = p.region
GROUP BY p.regional_manager, o.region
ORDER BY total_profit DESC;
