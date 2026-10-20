
-- Project: Product Funnel, Conversion & Retention Analytics
-- Purpose: Validate row counts, missing IDs, duplicate IDs,
-- timestamps, and relationships between tables.
-- Database: ProductFunnelDB

USE ProductFunnelDB;
GO

-- 1. Check row counts
-- Counts records in each imported table.
SELECT 'users' AS table_name, COUNT(*) AS total_rows
FROM dbo.users
UNION ALL
SELECT 'events', COUNT(*)
FROM dbo.events
UNION ALL
SELECT 'orders', COUNT(*)
FROM dbo.orders;


-- 2. Check missing user IDs
-- Counts users whose user_id is NULL.
SELECT COUNT(*) AS missing_user_ids
FROM dbo.users
WHERE user_id IS NULL;


-- 3. Check duplicate user IDs
-- Returns IDs that appear more than once.
SELECT user_id, COUNT(*) AS id_count
FROM dbo.users
GROUP BY user_id
HAVING COUNT(*) > 1;


-- 4. Check invalid event timestamps
-- Counts event timestamps that cannot convert to datetime2.
SELECT COUNT(*) AS invalid_event_times
FROM dbo.events
WHERE TRY_CONVERT(datetime2, event_time) IS NULL;


-- 5. Check events without a matching user
-- Counts event rows whose user_id is absent from users.
SELECT COUNT(*) AS events_without_matching_user
FROM dbo.events AS e
LEFT JOIN dbo.users AS u
    ON e.user_id = u.user_id
WHERE u.user_id IS NULL;


-- 6. Check orders without a matching user
-- Counts order rows whose user_id is absent from users.
SELECT COUNT(*) AS orders_without_matching_user
FROM dbo.orders AS o
LEFT JOIN dbo.users AS u
    ON o.user_id = u.user_id
WHERE u.user_id IS NULL;


-- 7. Check missing or negative revenue
-- Flags missing or negative revenue for investigation.
SELECT COUNT(*) AS invalid_revenue
FROM dbo.orders
WHERE revenue IS NULL
   OR revenue < 0;
