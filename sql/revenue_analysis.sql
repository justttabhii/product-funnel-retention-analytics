
-- Project: Product Funnel, Conversion & Retention Analytics
-- Purpose: Analyze overall and monthly revenue.
-- Database: ProductFunnelDB

USE ProductFunnelDB;
GO

-- ANALYSIS 1: Overall revenue performance
-- Counts orders, calculates total revenue, and finds average order value.

SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM dbo.orders;


-- ANALYSIS 2: Monthly revenue performance
-- Groups orders by year and month to identify revenue trends.

SELECT
    YEAR(order_datetime) AS order_year,
    MONTH(order_datetime) AS order_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM dbo.orders
GROUP BY
    YEAR(order_datetime),
    MONTH(order_datetime)
ORDER BY
    order_year,
    order_month;