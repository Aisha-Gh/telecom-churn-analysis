-- ========================================== --
-- File Name: churn_analysis.sql
-- project: telecom-churn-analysis

-- Description: Analytical queries to calculate churn metrics,
-- identify at-risk customers, and extract business insights.
-- Author: Aisha
-- Date: 01-11-2026
-- ========================================== --

USE telecom_churn;

-- ========================================== --
-- SECTION 1: OVERVIEW (KPIs)
-- ========================================== --
-- 1.1 Overall Churn Rate
SELECT
    COUNT(DISTINCT s.subscription_id) AS total_subscriptions,
    COUNT(DISTINCT c.subscription_id) AS churned_subscriptions,
    ROUND(COUNT(DISTINCT c.subscription_id) * 100.0 / COUNT(DISTINCT s.subscription_id) , 2) AS churn_rate_pct
FROM subscriptions s
LEFT JOIN churn c ON s.subscription_id = c.subscription_id;

-- 1.2 Active vs Churned Subscriptions
SELECT 
    status,
    COUNT(*) AS total_count
FROM subscriptions s
GROUP BY status;

SELECT
    SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) AS active_count,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_count
    FROM subscriptions;

-- ========================================== --
-- SECTION 2: SEGMENTATION ANALYSIS
-- ========================================== --
-- 2.1 Churn Rate by Contract Type
SELECT
    s.contract_type,
    COUNT(s.subscription_id) AS total_subscriptions,
    COUNT(c.subscription_id) AS churned_subscriptions,
    ROUND(COUNT(c.subscription_id) * 100.0 / COUNT(s.subscription_id), 2) AS churn_rate_pct
FROM subscriptions s
LEFT JOIN churn c ON s.subscription_id = c.subscription_id
GROUP BY s.contract_type;

-- 2.2 Churn Rate by Plan Tier
SELECT
    s.plan_tier,
    COUNT(s.subscription_id) AS total_subscriptions,
    COUNT(c.subscription_id) AS churned_subscriptions,
    ROUND(COUNT(c.subscription_id) * 100.0 / COUNT(s.subscription_id), 2) AS churn_rate_pct
FROM subscriptions s
LEFT JOIN churn c ON s.subscription_id = c.subscription_id
GROUP BY s.plan_tier;

-- 2.3 Churn Rate by City
SELECT
    cu.city,
    COUNT(s.subscription_id) AS total_subscriptions,
    COUNT(c.subscription_id) AS churned_subscriptions,
    ROUND(COUNT(c.subscription_id) * 100.0 / COUNT(s.subscription_id), 2) AS churn_rate_pct
FROM customers cu
JOIN subscriptions s ON cu.customer_id = s.customer_id
LEFT JOIN churn c ON s.subscription_id = c.subscription_id
GROUP BY cu.city;

-- ========================================== --
-- SECTION 3: ROOT CAUSE ANALYSIS
-- ========================================== --
-- 3.1 Impact of Complaints on Churn
SELECT 
    co.complaint_type,
    co.resolution_status,
    COUNT(s.subscription_id) AS total_subscriptions,
    COUNT(c.subscription_id) AS churned_subscriptions,
    ROUND(COUNT(c.subscription_id) * 100.0 / COUNT(s.subscription_id), 2) AS churn_rate_pct
FROM complaints co
JOIN subscriptions s ON co.subscription_id = s.subscription_id
LEFT JOIN churn c ON s.subscription_id = c.subscription_id
GROUP BY co.complaint_type, co.resolution_status;

-- 3.2 Impact of Payment Status on Churn
SELECT
    p.payment_status,
    COUNT(DISTINCT s.subscription_id) AS total_subscriptions,
    COUNT(DISTINCT c.subscription_id) AS churned_subscriptions,
    ROUND(COUNT(DISTINCT c.subscription_id) * 100.0 / COUNT(DISTINCT s.subscription_id), 2) AS churn_rate_pct
FROM payments p
JOIN subscriptions s ON p.subscription_id = s.subscription_id
LEFT JOIN churn c ON s.subscription_id = c.subscription_id
GROUP BY p.payment_status;

-- ========================================== --
-- SECTION 4:ADVANCED & INSIGHTS
-- ========================================== --
-- 4.1 Top Churn Reasons
SELECT 
    churn_reason,
    COUNT(*) AS total_churns
    FROM churn
    GROUP BY churn_reason
    ORDER BY total_churns DESC;

-- 4.2 Reactivation Rate
SELECT
    COUNT(subscription_id) AS total_churned,
    COUNT(reactivation_date) AS total_reactivation,
    ROUND(COUNT(reactivation_date) * 100.0 / COUNT(subscription_id), 2) AS reactivation_rate_pct
FROM churn;