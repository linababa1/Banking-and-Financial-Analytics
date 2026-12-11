-- Which transaction channels have the highest transaction volume and value?

SELECT 
    channels.channel_name,
    COUNT(transactions.transaction_id) AS transaction_count,
    SUM(transactions.transaction_amount) AS total_transaction
FROM transactions
JOIN channels ON transactions.channel_id = channels.channel_id
GROUP BY channels.channel_name
ORDER BY transaction_count DESC;

