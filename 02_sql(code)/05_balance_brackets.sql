-- 05_balance_brackets.sql
-- Purpose : Compare Zero Balance vs Funded customers
-- Question: Do customers with empty accounts churn differently from funded ones?
SELECT
    CASE WHEN Balance = 0 THEN 'Zero Balance' ELSE 'Funded' END  AS balance_bracket,
    COUNT(*)                                                     AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)  AS deposits_lost
FROM customers
GROUP BY balance_bracket;