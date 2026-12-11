-- Question: What share of transactions are successful, declined, pending, or recorded with an unexpected status?

SELECT 
    transaction_status,
    COUNT(transaction_id) AS status_count,
    ROUND(COUNT(transaction_id) * 100.0 / SUM(COUNT(transaction_id)) OVER(), 2) AS percentage_share
FROM transactions
GROUP BY transaction_status
ORDER BY status_count DESC;