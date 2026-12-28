-- 02_kpi_by_geography.sql
-- Purpose : Compare customer and deposit KPIs across France, Spain, and Germany
-- Question: Which country has the highest churn rate and loses the most deposits?
SELECT
    Geography                                                    AS geography,
    COUNT(*)                                                     AS total_customers,
    SUM(Exited)                                                  AS exited_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(SUM(Balance), 2)                                       AS total_deposits,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)  AS deposits_lost,
    ROUND(100.0 * SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END)
          / SUM(Balance), 2)                                     AS deposit_loss_rate_pct,
    ROUND(100.0 * SUM(Balance)
          / (SELECT SUM(Balance) FROM customers), 2)             AS deposit_share_pct
FROM customers
GROUP BY Geography
ORDER BY deposits_lost DESC;