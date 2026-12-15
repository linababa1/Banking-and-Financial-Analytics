-- Question: Which merchant categories account for the largest debit transaction values?

SELECT
    merchants.merchant_category,
    COUNT(transactions.transaction_id) AS TOTAL_TRANSACTIONS,
    SUM(transactions.transaction_amount) AS total_transaction_value
FROM transactions
JOIN merchants ON transactions.merchant_id = merchants.merchant_id
WHERE transaction_type = 'Debit'
GROUP BY merchants.merchant_category
ORDER BY total_transaction_value DESC;

