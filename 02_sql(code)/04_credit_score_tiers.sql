-- 04_credit_score_tiers.sql
-- Purpose : KPIs by credit score tier
-- Question: Which credit score tiers hold the most balance and churn the most?
SELECT
    CASE
        WHEN CreditScore < 580 THEN '1. Under 580'
        WHEN CreditScore BETWEEN 580 AND 669 THEN '2. 580 to 669'
        WHEN CreditScore BETWEEN 670 AND 739 THEN '3. 670 to 739'
        ELSE '4. 740 and above'
    END                                                          AS credit_tier,
    COUNT(*)                                                     AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                       AS avg_balance,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)  AS deposits_lost
FROM customers
GROUP BY credit_tier
ORDER BY credit_tier;