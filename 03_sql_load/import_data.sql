ALTER TABLE temp_transactions ADD COLUMN channel_id INT;
ALTER TABLE temp_transactions ADD COLUMN merchant_id INT;

-- Update channel_id
UPDATE temp_transactions t
SET channel_id = c.channel_id
FROM channels c
WHERE LOWER(t.channel_name) = LOWER(c.channel_name);

-- Update merchant_id
UPDATE temp_transactions t
SET merchant_id = m.merchant_id
FROM merchants m
WHERE LOWER(t.merchant_category) = LOWER(m.merchant_category);

ALTER TABLE temp_transactions 
ADD CONSTRAINT fk_channel FOREIGN KEY (channel_id) REFERENCES channels(channel_id),
ADD CONSTRAINT fk_merchant FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id);



SELECT 
    t.transaction_id, 
    t.customer_id, 
    t.channel_id, 
    c.channel_name,
    t.merchant_id,
    m.merchant_category,
    t.transaction_amount
FROM temp_transactions t
JOIN channels c ON t.channel_id = c.channel_id
JOIN merchants m ON t.merchant_id = m.merchant_id
LIMIT 5;