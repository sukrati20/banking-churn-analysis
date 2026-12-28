-- 01_kpi_overall.sql
-- Purpose : Overall customer and deposit KPIs
-- Author  : Your Name
-- Date    : 2026-12-26
-- Question: How many customers left, and how much money left with them?
SELECT
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS exited_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(SUM(Balance), 2)                                      AS total_deposits,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS deposits_lost,
    ROUND(100.0 * SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END)
          / SUM(Balance), 2)                                    AS deposit_loss_rate_pct
FROM customers;