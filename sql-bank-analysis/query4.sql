--4) Average account balance by city
SELECT 
    c.city,
    AVG(a.balance) AS avg_balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.city
ORDER BY avg_balance DESC;