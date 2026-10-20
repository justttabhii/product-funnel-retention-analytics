
-- Project: Product Funnel, Conversion & Retention Analytics
-- Purpose: Compare purchase behavior and revenue by acquisition channel.
-- Database: ProductFunnelDB

USE ProductFunnelDB;
GO

-- ANALYSIS 1: Purchase rate by acquisition channel
-- Counts users and users with a purchase event for each channel.

SELECT
    u.acquisition_channel,
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT CASE
        WHEN e.event_name = 'purchase' THEN u.user_id
    END) AS purchasers,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN e.event_name = 'purchase' THEN u.user_id
        END) / NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS purchase_rate_pct
FROM dbo.users AS u
LEFT JOIN dbo.events AS e
    ON u.user_id = e.user_id
GROUP BY u.acquisition_channel
ORDER BY purchase_rate_pct DESC;


-- ANALYSIS 2: Revenue by acquisition channel
-- Groups orders by each user's recorded acquisition channel.

SELECT
    u.acquisition_channel,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.revenue), 2) AS total_revenue,
    ROUND(AVG(o.revenue), 2) AS average_order_value
FROM dbo.users AS u
LEFT JOIN dbo.orders AS o
    ON u.user_id = o.user_id
GROUP BY u.acquisition_channel
ORDER BY total_revenue DESC;