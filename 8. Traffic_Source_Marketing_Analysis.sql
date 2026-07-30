
-- TRAFFIC SOURCE & MARKETING PERFORMANCE ANALYSIS

-- 1. Which traffic source generated the most website sessions?

SELECT
    COALESCE(utm_source, 'Direct Traffic') AS traffic_source,
    COUNT(*) AS total_sessions
FROM website_sessions
GROUP BY utm_source
ORDER BY total_sessions DESC;

-- 2. Which traffic source generated the most orders?

SELECT
    COALESCE(ws.utm_source, 'Direct Traffic') AS traffic_source,
    COUNT(o.order_id) AS total_orders
FROM website_sessions ws
LEFT JOIN orders o
ON ws.website_session_id = o.website_session_id
GROUP BY ws.utm_source
ORDER BY total_orders DESC;

-- 3. Which traffic source generated the highest revenue?

SELECT
    COALESCE(ws.utm_source, 'Direct Traffic') AS traffic_source,
    ROUND(SUM(o.price_usd), 2) AS revenue
FROM website_sessions ws
JOIN orders o
ON ws.website_session_id = o.website_session_id
GROUP BY ws.utm_source
ORDER BY revenue DESC;

-- 4. What is the conversion rate by traffic source?

SELECT
    COALESCE(ws.utm_source, 'Direct Traffic') AS traffic_source,
    COUNT(DISTINCT ws.website_session_id) AS sessions,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(
        COUNT(DISTINCT o.order_id)::NUMERIC /
        COUNT(DISTINCT ws.website_session_id) * 100,
        2
    ) AS conversion_rate
FROM website_sessions ws
LEFT JOIN orders o
ON ws.website_session_id = o.website_session_id
GROUP BY ws.utm_source
ORDER BY conversion_rate DESC;

-- 5. How many sessions came from each campaign?

SELECT
    COALESCE(utm_campaign, 'No Campaign') AS campaign,
    COUNT(*) AS total_sessions
FROM website_sessions
GROUP BY utm_campaign
ORDER BY total_sessions DESC;