-- CUSTOMER JOURNEY & FUNNEL ANALYSIS

-- 1. What are the top 10 most visited pages?

SELECT
    pageview_url,
    COUNT(*) AS total_pageviews
FROM website_pageviews
GROUP BY pageview_url
ORDER BY total_pageviews DESC
LIMIT 10;

-- 2. How many sessions started on each landing page?

WITH first_page AS (
    SELECT
        website_session_id,
        MIN(website_pageview_id) AS first_pageview_id
    FROM website_pageviews
    GROUP BY website_session_id
)

SELECT
    wp.pageview_url,
    COUNT(*) AS landing_page_sessions
FROM first_page fp
JOIN website_pageviews wp
ON fp.first_pageview_id = wp.website_pageview_id
GROUP BY wp.pageview_url
ORDER BY landing_page_sessions DESC;

-- 3. Which pages have the highest exit count?

WITH last_page AS (
    SELECT
        website_session_id,
        MAX(website_pageview_id) AS last_pageview_id
    FROM website_pageviews
    GROUP BY website_session_id
)

SELECT
    wp.pageview_url,
    COUNT(*) AS exits
FROM last_page lp
JOIN website_pageviews wp
ON lp.last_pageview_id = wp.website_pageview_id
GROUP BY wp.pageview_url
ORDER BY exits DESC;

-- 4. How many sessions reached the products page?

SELECT
    COUNT(DISTINCT website_session_id) AS product_page_sessions
FROM website_pageviews
WHERE pageview_url = '/products';

-- 5. How many sessions reached the cart page?

SELECT
    COUNT(DISTINCT website_session_id) AS cart_page_sessions
FROM website_pageviews
WHERE pageview_url = '/cart';

-- 6. How many sessions reached the shipping page?

SELECT
    COUNT(DISTINCT website_session_id) AS shipping_page_sessions
FROM website_pageviews
WHERE pageview_url = '/shipping';

-- 7. How many sessions reached the billing page?

SELECT
    COUNT(DISTINCT website_session_id) AS billing_page_sessions
FROM website_pageviews
WHERE pageview_url IN ('/billing', '/billing-2');

-- 8. How many sessions reached the thank-you page (completed purchase)?

SELECT
    COUNT(DISTINCT website_session_id) AS completed_orders
FROM website_pageviews
WHERE pageview_url = '/thank-you-for-your-order';