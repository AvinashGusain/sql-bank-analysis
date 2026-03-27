
--2) Monthly transaction volume
SELECT 
    DATEFROMPARTS(YEAR(transaction_date), MONTH(transaction_date), 1) AS month_start,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY DATEFROMPARTS(YEAR(transaction_date), MONTH(transaction_date), 1)
ORDER BY month_start;
