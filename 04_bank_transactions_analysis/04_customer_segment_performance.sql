-- Question: Which customer segments generate the highest transaction activity and value?

SELECT 
    customers.customer_segment,
    COUNT(transaction_id) AS transactions_count,
    SUM(transaction_amount) AS total_transaction_value
FROM customers
JOIN transactions on customers.customer_id = transactions.customer_id
GROUP BY customer_segment
ORDER BY total_transaction_value DESC;

