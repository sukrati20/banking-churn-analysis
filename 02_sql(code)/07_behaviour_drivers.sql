-- 07_behaviour_drivers.sql
-- Purpose : Churn rate and average balance by key customer behaviours
-- Question: How do products held, credit card ownership, and activity relate to churn?

-- 1. By Number of Products (1 to 4)
SELECT
    NumOfProducts                                                AS driver_value,
    COUNT(*)                                                     AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                       AS avg_balance
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- 2. By Credit Card Ownership (0 = No card, 1 = Has card)
SELECT
    HasCrCard                                                    AS driver_value,
    COUNT(*)                                                     AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                       AS avg_balance
FROM customers
GROUP BY HasCrCard
ORDER BY HasCrCard;

-- 3. By Active Membership (0 = Inactive, 1 = Active)
SELECT
    IsActiveMember                                               AS driver_value,
    COUNT(*)                                                     AS total_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                     AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                       AS avg_balance
FROM customers
GROUP BY IsActiveMember
ORDER BY IsActiveMember;