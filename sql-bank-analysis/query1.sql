--1. Total revenue generated
SELECT SUM(amount) AS total_debit_amount
FROM transactions
WHERE transaction_type = 'debit';