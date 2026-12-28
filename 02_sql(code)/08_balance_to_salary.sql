-- 08_balance_to_salary.sql
-- Purpose : Average balance-to-salary ratio by country (funded accounts only)
-- Question: How much of their annual income do funded customers keep with us in each market?
SELECT
    Geography                                                    AS geography,
    COUNT(*)                                                     AS funded_customers,
    ROUND(AVG(Balance / EstimatedSalary), 2)                     AS avg_ratio,
    ROUND(AVG(CASE
        WHEN EstimatedSalary >= 10000 THEN Balance / EstimatedSalary
        ELSE NULL
    END), 2)                                                     AS avg_ratio_salary_10k_plus
FROM customers
WHERE Balance > 0
GROUP BY Geography
ORDER BY avg_ratio_salary_10k_plus DESC;