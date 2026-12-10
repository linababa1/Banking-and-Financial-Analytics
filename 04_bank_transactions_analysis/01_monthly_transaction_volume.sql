-- Question: How do monthly transaction volumes and values compare for debits and credits?

SELECT 
    DATE_TRUNC('month', transaction_date) AS month,
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_transaction_value
FROM transactions
GROUP BY month, transaction_type
ORDER BY month;