-- 06_age_brackets.sql
-- Purpose : Retained vs Exited counts and churn rate by age bracket
-- Question: Which age groups have the highest churn rates?
SELECT
    CASE
        WHEN Age < 30 THEN '18-29'
        WHEN Age < 40 THEN '30-39'
        WHEN Age < 50 THEN '40-49'
        WHEN Age < 60 THEN '50-59'
        ELSE '60+'
    END                                                          AS age_bracket,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END)                  AS retained,
    SUM(Exited)                                                  AS exited,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct
FROM customers
GROUP BY age_bracket
ORDER BY age_bracket;