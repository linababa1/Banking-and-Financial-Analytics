-- Question: Which customers have the highest transaction frequency and total transaction value?

SELECT 
    customers.customer_id,
    customers.customer_segment,
    customers.account_type,
    COUNT(transaction_id) AS TOTAL_TRANSACTIONS,
    SUM(transaction_amount) AS  TOTAL_TRANSACTION_VALUE,
    ROUND(AVG(transaction_amount), 2) AVG_TRANSACTION_VALUE
FROM transactions
JOIN customers ON transactions.customer_id = customers.customer_id
GROUP BY customers.customer_id, customers.customer_segment, customers.account_type
ORDER BY TOTAL_TRANSACTIONS DESC, TOTAL_TRANSACTION_VALUE DESC
LIMIT 10;