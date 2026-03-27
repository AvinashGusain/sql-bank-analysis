--5) Customer transaction ranking
WITH customer_tx AS (
    SELECT 
        c.customer_id,
        c.name,
        COUNT(t.transaction_id) AS transaction_count
    FROM customers c
    JOIN accounts a ON c.customer_id = a.customer_id
    JOIN transactions t ON a.account_id = t.account_id
    GROUP BY c.customer_id, c.name
)
SELECT 
    customer_id,
    name,
    transaction_count,
    RANK() OVER (ORDER BY transaction_count DESC) AS customer_rank
FROM customer_tx
ORDER BY customer_rank;