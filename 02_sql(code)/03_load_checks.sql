SELECT Exited, COUNT(*) AS customers
FROM customers
GROUP BY Exited;