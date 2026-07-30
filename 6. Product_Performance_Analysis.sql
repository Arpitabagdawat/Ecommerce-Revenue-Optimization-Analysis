-- PRODUCT PERFORMANCE ANALYSIS

-- 1. How many units of each product have been sold?

SELECT
    p.product_name,
    COUNT(oi.order_item_id) AS units_sold
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY units_sold DESC;


-- =========================================================

-- 2. Which product generated the highest revenue?

SELECT
    p.product_name,
    ROUND(SUM(oi.price_usd), 2) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- 3. Which product generated the highest profit?

SELECT
    p.product_name,
    ROUND(SUM(oi.price_usd - oi.cogs_usd), 2) AS total_profit
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_profit DESC;

-- 4. What is the average selling price of each product?

SELECT
    p.product_name,
    ROUND(AVG(oi.price_usd), 2) AS average_price
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY average_price DESC;

-- 5. How many primary product purchases were made for each product?

SELECT
    p.product_name,
    COUNT(*) AS primary_purchases
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
WHERE oi.is_primary_item = 1
GROUP BY p.product_name
ORDER BY primary_purchases DESC;

-- 6. How many times was each product purchased as an additional (cross-sell) item?

SELECT
    p.product_name,
    COUNT(*) AS cross_sell_purchases
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
WHERE oi.is_primary_item = 0
GROUP BY p.product_name
ORDER BY cross_sell_purchases DESC;