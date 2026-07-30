-- REFUND ANALYSIS

-- 1. Which products have the highest number of refunds?

SELECT
    p.product_name,
    COUNT(r.order_item_refund_id) AS total_refunds
FROM order_item_refunds r
JOIN order_items oi
ON r.order_item_id = oi.order_item_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_refunds DESC;

-- 2. Refund amount by product

SELECT
    p.product_name,
    ROUND(SUM(r.refund_amount_usd),2) AS total_refund_amount
FROM order_item_refunds r
JOIN order_items oi
ON r.order_item_id = oi.order_item_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_refund_amount DESC;

-- 3. Overall refund rate

SELECT
    ROUND(
        COUNT(DISTINCT order_item_refund_id)::NUMERIC /
        COUNT(DISTINCT order_item_id) * 100,
        2
    ) AS refund_rate
FROM order_items
LEFT JOIN order_item_refunds
USING(order_item_id);

-- 4. Monthly refund trend

SELECT
    DATE_TRUNC('month', created_at) AS month,
    COUNT(*) AS refunds
FROM order_item_refunds
GROUP BY month
ORDER BY month;

-- 5. Which product has the highest refund rate?

SELECT
    p.product_name,
    COUNT(r.order_item_refund_id) AS refunds,
    COUNT(oi.order_item_id) AS items_sold,
    ROUND(
        COUNT(r.order_item_refund_id)::NUMERIC /
        COUNT(oi.order_item_id) * 100,
        2
    ) AS refund_rate
FROM order_items oi
LEFT JOIN order_item_refunds r
ON oi.order_item_id = r.order_item_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY refund_rate DESC;