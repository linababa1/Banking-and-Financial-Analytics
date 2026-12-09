CREATE TABLE temp_transactions (
    transaction_id VARCHAR(30),
    customer_id VARCHAR(20),
    transaction_date DATE,
    transaction_type VARCHAR(50),
    transaction_amount NUMERIC(12,2),
    transaction_fee NUMERIC(10,2),
    transaction_status VARCHAR(50),
    fraud_flag BOOLEAN,
    channel_name VARCHAR(50),
    merchant_category VARCHAR(100)
);

COPY temp_transactions
FROM 'C:/Analytics Engineer/Data Analyst Projects/Banking and Financial Analytics/01_Data/transactions.csv'
DELIMITER ','
CSV HEADER;

INSERT INTO temp_transactions (
    transaction_id, 
    customer_id, 
    channel_name, 
    merchant_category, 
    transaction_date, 
    transaction_type, 
    transaction_amount, 
    transaction_fee, 
    transaction_status, 
    fraud_flag
)
SELECT 
    t.transaction_id,
    t.customer_id,
    c.channel_id,    -- Gets the ID from the channels table
    m.merchant_id,   -- Gets the ID from the merchants table
    t.transaction_date,
    t.transaction_type,
    t.transaction_amount,
    t.transaction_fee,
    t.transaction_status,
    t.fraud_flag
FROM temp_transactions t
LEFT JOIN channels c ON t.channel_name = c.channel_name
LEFT JOIN merchants m ON t.merchant_category = m.merchant_category;

