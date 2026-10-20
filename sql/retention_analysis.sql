
-- Project: Product Funnel, Conversion & Customer Retention Analytics
-- Purpose: Measure repeat-purchase retention by first-purchase month.
-- Database: ProductFunnelDB

USE ProductFunnelDB;
GO

-- 1. Find each customer's first purchase month.
WITH first_purchase AS (
    SELECT
        user_id,
        DATEFROMPARTS(
            YEAR(MIN(order_datetime)),
            MONTH(MIN(order_datetime)),
            1
        ) AS cohort_month
    FROM dbo.orders
    WHERE order_datetime IS NOT NULL
    GROUP BY user_id
),

-- 2. Count each customer's orders by calendar month.
customer_monthly_orders AS (
    SELECT DISTINCT
        user_id,
        DATEFROMPARTS(
            YEAR(order_datetime),
            MONTH(order_datetime),
            1
        ) AS order_month
    FROM dbo.orders
    WHERE order_datetime IS NOT NULL
),

-- 3. Calculate months since each customer's first purchase.
cohort_activity AS (
    SELECT
        fp.cohort_month,
        DATEDIFF(
            MONTH,
            fp.cohort_month,
            cmo.order_month
        ) AS months_since_first_purchase,
        fp.user_id
    FROM first_purchase AS fp
    INNER JOIN customer_monthly_orders AS cmo
        ON fp.user_id = cmo.user_id
    WHERE cmo.order_month >= fp.cohort_month
),

-- 4. Count retained customers in each cohort and month.
retention_summary AS (
    SELECT
        cohort_month,
        months_since_first_purchase,
        COUNT(DISTINCT user_id) AS retained_customers
    FROM cohort_activity
    GROUP BY
        cohort_month,
        months_since_first_purchase
),

-- 5. Count the original customers in each cohort.
cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT user_id) AS cohort_customers
    FROM first_purchase
    GROUP BY cohort_month
)

SELECT
    rs.cohort_month,
    rs.months_since_first_purchase,
    cs.cohort_customers,
    rs.retained_customers,
    CAST(
        100.0 * rs.retained_customers /
        NULLIF(cs.cohort_customers, 0)
        AS DECIMAL(5, 2)
    ) AS retention_pct
FROM retention_summary AS rs
INNER JOIN cohort_sizes AS cs
    ON rs.cohort_month = cs.cohort_month
ORDER BY
    rs.cohort_month,
    rs.months_since_first_purchase;