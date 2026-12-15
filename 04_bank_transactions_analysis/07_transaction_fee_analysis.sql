-- Question: How do transaction fees vary by channel, account type, and transaction type?

SELECT * FROM transactions
select * from customers;
SELECT * FROM channels;

SELECT
    transaction_type,
    customers.account_type,
    channels.channel_name,
    SUM(transaction_fee) AS TOTAL_TRANSACTION_FEE
FROM transactions
JOIN customers ON transactions.customer_id = customers.customer_id
JOIN channels ON transactions.channel_id = channels.channel_id
GROUP BY transaction_type, customers.account_type, channels.channel_name
ORDER BY TOTAL_TRANSACTION_FEE DESC;
