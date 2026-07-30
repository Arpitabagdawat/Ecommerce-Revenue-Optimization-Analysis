-- 1. How many total website sessions were recorded?

SELECT
    COUNT(*) AS total_sessions
FROM website_sessions;

-- 2. How many total pageviews were recorded?

SELECT
    COUNT(*) AS total_pageviews
FROM website_pageviews;

-- 3. What is the average number of pageviews per session?

SELECT
    ROUND(
        COUNT(wp.website_pageview_id)::NUMERIC /
        COUNT(DISTINCT ws.website_session_id),
        2
    ) AS avg_pageviews_per_session
FROM website_sessions ws
JOIN website_pageviews wp
ON ws.website_session_id = wp.website_session_id;