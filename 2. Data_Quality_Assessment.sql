-- 1. Are there any duplicate primary keys in the Orders table?

SELECT
    order_id,
    COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- 2. Are there any duplicate Order Items?

SELECT
    order_item_id,
    COUNT(*)
FROM order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1;


-- 3. Are there any duplicate Website Sessions?

SELECT
    website_session_id,
    COUNT(*)
FROM website_sessions
GROUP BY website_session_id
HAVING COUNT(*) > 1;


-- 4. Are there any duplicate Website Pageviews?

SELECT
    website_pageview_id,
    COUNT(*)
FROM website_pageviews
GROUP BY website_pageview_id
HAVING COUNT(*) > 1;


-- Missing Value Checks

-- 5. Check NULL values in Orders

SELECT
    COUNT(*) AS null_rows
FROM orders
WHERE
    order_id IS NULL
    OR created_at IS NULL
    OR website_session_id IS NULL
    OR user_id IS NULL
    OR primary_product_id IS NULL;


-- 6. Check NULL values in Website Sessions

SELECT
    COUNT(*) AS null_rows
FROM website_sessions
WHERE
    website_session_id IS NULL
    OR created_at IS NULL
    OR user_id IS NULL;


-- Referential Integrity Checks

-- 7. Are there any Orders without a matching Website Session?

SELECT
    COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN website_sessions ws
ON o.website_session_id = ws.website_session_id
WHERE ws.website_session_id IS NULL;


-- 8. Are there any Order Items without a matching Order?

SELECT
    COUNT(*) AS orphan_order_items
FROM order_items oi
LEFT JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Dataset Validation

-- 9. What is the date range of the dataset?

SELECT
    MIN(created_at) AS start_date,
    MAX(created_at) AS end_date
FROM website_sessions;

-- Business Rule Validation

-- 10. Check for invalid prices

SELECT *
FROM orders
WHERE
    price_usd <= 0
    OR cogs_usd <= 0;


-- 11. Check for invalid quantities

SELECT *
FROM orders
WHERE
    items_purchased <= 0;

-- Categorical Value Validation

-- 12. Check distinct device types

SELECT DISTINCT device_type
FROM website_sessions;


-- 13. Check distinct traffic sources

SELECT DISTINCT utm_source
FROM website_sessions;


-- 14. Check distinct campaigns

SELECT DISTINCT utm_campaign
FROM website_sessions;