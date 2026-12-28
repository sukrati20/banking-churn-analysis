-- 03_kpi_by_gender.sql
-- Purpose : KPIs by geography and gender
-- Question: How do churn rates and deposits lost differ between male and female customers in each market?
SELECT
    Geography                                                    AS geography,
    Gender                                                       AS gender,
    COUNT(*)                                                     AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)  AS deposits_lost
FROM customers
GROUP BY Geography, Gender
ORDER BY Geography, Gender;