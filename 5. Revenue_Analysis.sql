-- REVENUE ANALYSIS

-- 1. What is the Average Order Value (AOV)?

SELECT
    ROUND(AVG(price_usd), 2) AS average_order_value
FROM orders;

-- 2. How many orders were placed each month?

SELECT
    DATE_TRUNC('month', created_at) AS month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month;

-- 3. What is the monthly revenue trend?

SELECT
    DATE_TRUNC('month', created_at) AS month,
    ROUND(SUM(price_usd), 2) AS total_revenue
FROM orders
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month;

-- 4. What is the monthly profit trend?

SELECT
    DATE_TRUNC('month', created_at) AS month,
    ROUND(SUM(price_usd - cogs_usd), 2) AS total_profit
FROM orders
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month;

-- 5. Which month generated the highest revenue?

SELECT
    DATE_TRUNC('month', created_at) AS month,
    ROUND(SUM(price_usd), 2) AS total_revenue
FROM orders
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY total_revenue DESC;

-- 6. What is the average profit per order?

SELECT
    ROUND(AVG(price_usd - cogs_usd), 2) AS average_profit_per_order
FROM orders;