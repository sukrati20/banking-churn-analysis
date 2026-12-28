-- 10_high_risk_segments.sql
-- Purpose : Identify high-risk Geography x NumOfProducts segments using HAVING
-- Question: Which large customer segments (100+ customers) churn above the overall bank average?
SELECT
    Geography                                AS geography,
    NumOfProducts                            AS num_products,
    COUNT(*)                                 AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Geography, NumOfProducts
HAVING COUNT(*) >= 100
   AND (100.0 * SUM(Exited) / COUNT(*)) > (SELECT 100.0 * SUM(Exited) / COUNT(*) FROM customers)
ORDER BY churn_rate_pct DESC;