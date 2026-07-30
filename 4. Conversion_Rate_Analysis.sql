-- CONVERSION RATE ANALYSIS

-- 1. How many website sessions resulted in an order?

SELECT
    COUNT(DISTINCT website_session_id) AS converted_sessions
FROM orders;


-- 2. What is the overall website conversion rate?

SELECT
    ROUND(
        COUNT(DISTINCT o.website_session_id) * 100.0 /
        COUNT(DISTINCT ws.website_session_id),
        2
    ) AS conversion_rate_percentage
FROM website_sessions ws
LEFT JOIN orders o
ON ws.website_session_id = o.website_session_id;

-- 3. How many sessions did not result in an order?

SELECT
    COUNT(*) - (
        SELECT COUNT(DISTINCT website_session_id)
        FROM orders
    ) AS non_converted_sessions
FROM website_sessions;

-- 4. What is the conversion rate by device type?

SELECT
    ws.device_type,
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,
    COUNT(DISTINCT o.website_session_id) AS converted_sessions,
    ROUND(
        COUNT(DISTINCT o.website_session_id) * 100.0 /
        COUNT(DISTINCT ws.website_session_id),
        2
    ) AS conversion_rate_percentage
FROM website_sessions ws
LEFT JOIN orders o
ON ws.website_session_id = o.website_session_id
GROUP BY ws.device_type;

-- 5. Which traffic source has the highest conversion rate?

SELECT
    ws.utm_source,
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,
    COUNT(DISTINCT o.website_session_id) AS converted_sessions,
    ROUND(
        COUNT(DISTINCT o.website_session_id) * 100.0 /
        COUNT(DISTINCT ws.website_session_id),
        2
    ) AS conversion_rate_percentage
FROM website_sessions ws
LEFT JOIN orders o
ON ws.website_session_id = o.website_session_id
GROUP BY ws.utm_source
ORDER BY conversion_rate_percentage DESC;