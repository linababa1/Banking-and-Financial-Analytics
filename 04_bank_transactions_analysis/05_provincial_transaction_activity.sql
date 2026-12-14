-- Question: How does transaction activity differ across South African provinces?

SELECT
    customers.province,
    COUNT(transaction_id) transaction_count,
    SUM(transaction_amount) AS total_transactions,
    ROUND(AVG(transaction_amount), 2) AS AVG_TOTAL_TRANSACTION,
    SUM(transaction_fee) AS total_transaction_fee
FROM transactions
JOIN customers ON transactions.customer_id = customers.customer_id
WHERE customers.province != 'Unknown'
GROUP BY customers.province
ORDER BY transaction_count DESC;