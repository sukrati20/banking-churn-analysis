-- 09_retention_audit.sql
-- Purpose : Executive retention audit list of high-balance exited customers
-- Question: Which high-value customers (> €100,000) left, and what is the total exposure?

-- 1. Top 50 exited high-value customers by balance
SELECT
    CustomerId,
    Surname,
    Geography,
    Age,
    CreditScore,
    NumOfProducts,
    IsActiveMember,
    ROUND(Balance, 2) AS Balance
FROM customers
WHERE Exited = 1
  AND Balance > 100000
ORDER BY Balance DESC
LIMIT 50;

-- 2. Full summary of ALL exited customers with Balance > €100,000
SELECT
    COUNT(*)                 AS total_high_value_exits,
    ROUND(SUM(Balance), 2)   AS total_high_value_deposits_lost
FROM customers
WHERE Exited = 1
  AND Balance > 100000;