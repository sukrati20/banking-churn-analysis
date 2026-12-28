SELECT MIN(CreditScore) AS min_score, MAX(CreditScore) AS max_score,
       MIN(Age) AS min_age, MAX(Age) AS max_age,
       MIN(Balance) AS min_bal, MAX(Balance) AS max_bal
FROM customers;