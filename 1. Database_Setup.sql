
-- CREATE TABLES

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    website_session_id INT,
    user_id INT,
    primary_product_id INT,
    items_purchased INT,
    price_usd NUMERIC(10,2),
    cogs_usd NUMERIC(10,2)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    order_id INT,
    product_id INT,
    is_primary_item INT,
    price_usd NUMERIC(10,2),
    cogs_usd NUMERIC(10,2)
);

CREATE TABLE order_item_refunds (
    order_item_refund_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    order_item_id INT,
    order_id INT,
    refund_amount_usd NUMERIC(10,2)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    product_name VARCHAR(100)
);

CREATE TABLE website_sessions (
    website_session_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    user_id INT,
    is_repeat_session INT,
    utm_source VARCHAR(100),
    utm_campaign VARCHAR(100),
    utm_content VARCHAR(100),
    device_type VARCHAR(50),
    http_referer VARCHAR(255)
);

CREATE TABLE website_pageviews (
    website_pageview_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    website_session_id INT,
    pageview_url VARCHAR(255)
);


-- VERIFY DATA IMPORT

SELECT 'orders' AS table_name, COUNT(*) AS total_rows
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items

UNION ALL

SELECT 'order_item_refunds', COUNT(*)
FROM order_item_refunds

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'website_sessions', COUNT(*)
FROM website_sessions

UNION ALL

SELECT 'website_pageviews', COUNT(*)
FROM website_pageviews;


-- PREVIEW DATA


SELECT *
FROM orders
LIMIT 10;


-- INITIAL BUSINESS SUMMARY

SELECT
    COUNT(*) AS total_orders,
    SUM(price_usd) AS total_revenue,
    SUM(cogs_usd) AS total_cost,
    SUM(price_usd - cogs_usd) AS total_profit
FROM orders;