-- ============================================
-- OTT CUSTOMER CHURN ANALYSIS
-- SQL PROJECT
-- Author: Sonu Kumar Jha
-- Database: customer_churn.db
-- ============================================


-- 1. CHECK ALL CUSTOMERS

SELECT *
FROM db_customer;


-- 2. CHECK SUBSCRIPTION DETAILS

SELECT *
FROM db_subscription;


-- 3. CHECK CUSTOMER SUPPORT DATA

SELECT *
FROM db_support;


-- 4. TOTAL CUSTOMERS

SELECT
    COUNT(DISTINCT customerid) AS total_customers
FROM db_customer;


-- 5. TOTAL CHURNED CUSTOMERS

SELECT
    COUNT(*) AS churned_customers
FROM db_subscription
WHERE cancellation_date IS NOT NULL;


-- 6. OVERALL CHURN RATE

SELECT
    ROUND(
        COUNT(CASE WHEN cancellation_date IS NOT NULL
        THEN 1 END) * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM db_subscription;


-- 7. RETENTION RATE

SELECT
    ROUND(
        COUNT(CASE WHEN cancellation_date IS NULL
        THEN 1 END) * 100.0 / COUNT(*), 2
    ) AS retention_rate
FROM db_subscription;


-- 8. CHURN BY PLAN TYPE

SELECT
    plan_type,
    COUNT(*) AS total_customers,
    SUM(
        CASE WHEN cancellation_date IS NOT NULL
        THEN 1 ELSE 0 END
    ) AS churned_customers,

    ROUND(
        AVG(
            CASE WHEN cancellation_date IS NOT NULL
            THEN 1.0 ELSE 0.0 END
        ) * 100, 2
    ) AS churn_rate

FROM db_subscription
GROUP BY plan_type;


-- 9. CHURN BY CONTRACT TYPE

SELECT
    contract_type,
    COUNT(*) AS total_customers,

    ROUND(
        AVG(
            CASE WHEN cancellation_date IS NOT NULL
            THEN 1.0 ELSE 0.0 END
        ) * 100, 2
    ) AS churn_rate

FROM db_subscription
GROUP BY contract_type;


-- 10. CHURN BY STATE

SELECT
    c.state,
    COUNT(s.customerid) AS total_customers,

    SUM(
        CASE WHEN s.cancellation_date IS NOT NULL
        THEN 1 ELSE 0 END
    ) AS churned_customers

FROM db_subscription s

LEFT JOIN db_customer c
ON s.customerid = c.customerid

GROUP BY c.state
ORDER BY churned_customers DESC;


-- 11. CHURN BY SUBSCRIPTION TYPE

SELECT
    subscription_type,
    COUNT(*) AS total_customers,

    ROUND(
        AVG(
            CASE WHEN cancellation_date IS NOT NULL
            THEN 1.0 ELSE 0.0 END
        ) * 100, 2
    ) AS churn_rate

FROM db_subscription
GROUP BY subscription_type;


-- 12. AVERAGE REVENUE PER USER (ARPU)

SELECT
    ROUND(AVG(monthly_charges), 2) AS ARPU
FROM db_subscription;


-- 13. REVENUE AT RISK

SELECT
    ROUND(SUM(monthly_charges), 2) AS revenue_at_risk

FROM db_subscription
WHERE cancellation_date IS NOT NULL;


-- 14. CLTV LOST DUE TO CHURN

SELECT
    SUM(cltv) AS total_cltv_lost

FROM db_subscription
WHERE cancellation_date IS NOT NULL;


-- 15. CANCELLATION REASONS

SELECT
    cancellation_reason,
    COUNT(*) AS total_cancellations

FROM db_subscription
WHERE cancellation_reason IS NOT NULL

GROUP BY cancellation_reason
ORDER BY total_cancellations DESC;


-- 16. MONTHLY CHURN TREND

SELECT
    strftime('%Y-%m', cancellation_date) AS churn_month,
    COUNT(*) AS churned_customers

FROM db_subscription

WHERE cancellation_date IS NOT NULL

GROUP BY churn_month
ORDER BY churn_month;


-- 17. HIGH RISK CUSTOMERS

SELECT
    customerid,
    plan_type,
    contract_type,
    monthly_charges,
    churn_score

FROM db_subscription

WHERE churn_score >= 70

ORDER BY churn_score DESC;


-- 18. CUSTOMER TENURE

SELECT
    customerid,

    CAST(
        julianday(
            COALESCE(cancellation_date, date('now'))
        ) -
        julianday(subscription_start_date)
        AS INTEGER
    ) AS tenure_days

FROM db_subscription;


-- 19. SUPPORT ESCALATION ANALYSIS

SELECT
    s.escalations,

    COUNT(DISTINCT s.customerid) AS total_customers,

    ROUND(
        AVG(
            CASE WHEN sub.cancellation_date IS NOT NULL
            THEN 1.0 ELSE 0.0 END
        ) * 100, 2
    ) AS churn_rate

FROM db_support s

JOIN db_subscription sub
ON s.customerid = sub.customerid

GROUP BY s.escalations;


-- 20. CUSTOMER COMPLAINT COUNT

SELECT
    customerid,
    COUNT(*) AS complaint_count

FROM db_support

GROUP BY customerid

ORDER BY complaint_count DESC;


-- ============================================
-- END OF SQL QUERIES
-- ============================================