
--6) High-risk transactions above average
WITH avg_transaction AS (
    SELECT AVG(amount) AS avg_amt
    FROM transactions
)
SELECT t.*
FROM transactions t
CROSS JOIN avg_transaction a
WHERE t.amount > a.avg_amt
ORDER BY t.amount DESC;
