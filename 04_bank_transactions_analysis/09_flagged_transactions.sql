-- Question: What patterns appear among transactions flagged for review by channel, amount, and category?

-- SELECT * FROM channels;
SELECT
    channels.channel_name,
    merchants.merchant_category,
    transaction_type,
    transaction_status,
    COUNT(transaction_id) AS flagged_transacions,
    SUM(transaction_amount) AS total_flagged_amounts,
    ROUND(AVG(transaction_amount),2) AS Avg_flagged_amount,
    fraud_flag
FROM transactions
JOIN merchants on transactions.merchant_id = merchants.merchant_id
JOIN channels on transactions.channel_id = channels.channel_id
WHERE fraud_flag = TRUE
GROUP BY transaction_type, transaction_status, merchants.merchant_category, channels.channel_name, fraud_flag
ORDER BY flagged_transacions DESC, total_flagged_amounts DESC;