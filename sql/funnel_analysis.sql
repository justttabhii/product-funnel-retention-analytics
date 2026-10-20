
-- Project: Product Funnel, Conversion & Retention Analytics
-- Purpose: Calculate conversion rates between funnel stages.
-- Database: ProductFunnelDB
-- Note: Uses each user's first timestamp for each event type.

USE ProductFunnelDB;
GO

WITH user_steps AS (
    SELECT
        user_id,
        MIN(CASE WHEN event_name = 'product_view'
            THEN event_datetime END) AS view_time,
        MIN(CASE WHEN event_name = 'add_to_cart'
            THEN event_datetime END) AS cart_time,
        MIN(CASE WHEN event_name = 'begin_checkout'
            THEN event_datetime END) AS checkout_time,
        MIN(CASE WHEN event_name = 'purchase'
            THEN event_datetime END) AS purchase_time
    FROM dbo.events
    GROUP BY user_id
),
funnel AS (
    SELECT
        SUM(CASE WHEN view_time IS NOT NULL
            THEN 1 ELSE 0 END) AS viewers,
        SUM(CASE WHEN view_time IS NOT NULL
            AND cart_time > view_time
            THEN 1 ELSE 0 END) AS cart_users,
        SUM(CASE WHEN cart_time IS NOT NULL
            AND checkout_time > cart_time
            THEN 1 ELSE 0 END) AS checkout_users,
        SUM(CASE WHEN checkout_time IS NOT NULL
            AND purchase_time > checkout_time
            THEN 1 ELSE 0 END) AS purchasers
    FROM user_steps
)

-- viewers: Unique users who viewed a product.
-- cart_users: Users who added to cart after viewing.
-- checkout_users: Users who reached checkout after adding to cart.
-- purchasers: Users who purchased after reaching checkout.
-- view_to_cart_pct: Conversion rate from product view to cart.
-- cart_to_checkout_pct: Conversion rate from cart to checkout.
-- checkout_to_purchase_pct: Conversion rate from checkout to purchase.
-- overall_conversion_pct: Overall view-to-purchase rate from the stage counts.

SELECT
    viewers,
    cart_users,
    checkout_users,
    purchasers,
    ROUND(100.0 * cart_users /
        NULLIF(viewers, 0), 2) AS view_to_cart_pct,
    ROUND(100.0 * checkout_users /
        NULLIF(cart_users, 0), 2) AS cart_to_checkout_pct,
    ROUND(100.0 * purchasers /
        NULLIF(checkout_users, 0), 2) AS checkout_to_purchase_pct,
    ROUND(100.0 * purchasers /
        NULLIF(viewers, 0), 2) AS overall_conversion_pct
FROM funnel;
