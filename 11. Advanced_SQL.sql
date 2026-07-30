-- PART 1 : SQL VIEWS

-- View 1 : Monthly Revenue Summary

CREATE VIEW monthly_revenue_summary AS
SELECT
    DATE_TRUNC('month', created_at) AS month,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(price_usd),2) AS total_revenue,
    ROUND(SUM(cogs_usd),2) AS total_cost,
    ROUND(SUM(price_usd-cogs_usd),2) AS total_profit
FROM orders
GROUP BY DATE_TRUNC('month', created_at);

SELECT *
FROM monthly_revenue_summary;

-- View 2 : Product Sales Summary

CREATE VIEW product_sales_summary AS
SELECT
    p.product_name,
    COUNT(oi.order_item_id) AS items_sold,
    ROUND(SUM(oi.price_usd),2) AS revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name;

SELECT *
FROM product_sales_summary;

-- PART 2 : WINDOW FUNCTIONS

-- 1. Rank Products by Revenue

SELECT
    p.product_name,
    ROUND(SUM(oi.price_usd),2) AS revenue,
    RANK() OVER(ORDER BY SUM(oi.price_usd) DESC) AS revenue_rank
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name;

-- 2. Dense Rank Products

SELECT
    p.product_name,
    ROUND(SUM(oi.price_usd),2) AS revenue,
    DENSE_RANK() OVER(ORDER BY SUM(oi.price_usd) DESC) AS dense_rank
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name;

-- 3. Running Monthly Revenue

SELECT
    DATE_TRUNC('month', created_at) AS month,
    SUM(price_usd) AS monthly_revenue,
    SUM(SUM(price_usd))
    OVER(ORDER BY DATE_TRUNC('month', created_at))
    AS running_revenue
FROM orders
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month;

-- 4. Previous Month Revenue

SELECT
    DATE_TRUNC('month', created_at) AS month,
    SUM(price_usd) AS revenue,
    LAG(SUM(price_usd))
    OVER(ORDER BY DATE_TRUNC('month', created_at))
    AS previous_month_revenue
FROM orders
GROUP BY DATE_TRUNC('month', created_at);

-- 5. Revenue Difference

SELECT
    DATE_TRUNC('month', created_at) AS month,
    SUM(price_usd) AS revenue,
    SUM(price_usd)
    -
    LAG(SUM(price_usd))
    OVER(ORDER BY DATE_TRUNC('month', created_at))
    AS revenue_growth
FROM orders
GROUP BY DATE_TRUNC('month', created_at);

-- PART 3 : INDEXES

-- Index 1

CREATE INDEX idx_orders_created_at
ON orders(created_at);

-- Index 2

CREATE INDEX idx_sessions_user
ON website_sessions(user_id);