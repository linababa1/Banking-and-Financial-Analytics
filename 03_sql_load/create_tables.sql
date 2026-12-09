
-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    account_type VARCHAR(50),
    account_balance NUMERIC(14,2),
    customer_segment VARCHAR(50),
    age_band VARCHAR(20),
    province VARCHAR(50)
);

-- 2. CHANNELS TABLE
CREATE TABLE channels (
    channel_id SERIAL PRIMARY KEY,
    channel_name VARCHAR(100) UNIQUE NOT NULL
);

-- 3. MERCHANTS TABLE
CREATE TABLE merchants (
    merchant_id SERIAL PRIMARY KEY,
    merchant_category VARCHAR(100) UNIQUE NOT NULL
);

-- 4. TRANSACTIONS TABLE
CREATE TABLE transactions (
    transaction_id VARCHAR(30) PRIMARY KEY,
    customer_id VARCHAR(20),
    channel_id INT,
    merchant_id INT,
    transaction_date DATE,
    transaction_type VARCHAR(50),
    transaction_amount NUMERIC(12,2),
    transaction_fee NUMERIC(10,2),
    transaction_status VARCHAR(50),
    fraud_flag BOOLEAN,

    -- Foreign key relationships
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_channel
        FOREIGN KEY (channel_id)
        REFERENCES channels(channel_id),

    CONSTRAINT fk_merchant
        FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id)
);


-- 1. Load Customers
COPY customers(customer_id, account_type, account_balance, customer_segment, age_band, province)
FROM 'C:\Analytics Engineer\Data Analyst Projects\Banking and Financial Analytics\01_Data\customers.csv'
DELIMITER ','
CSV HEADER;

-- 2. Load Channels
COPY channels(channel_name)
FROM 'C:\Analytics Engineer\Data Analyst Projects\Banking and Financial Analytics\01_Data\channels.csv'
DELIMITER ','
CSV HEADER;

-- 3. Load Merchants
COPY merchants(merchant_category)
FROM 'C:\Analytics Engineer\Data Analyst Projects\Banking and Financial Analytics\01_Data\merchants.csv'
DELIMITER ','
CSV HEADER;

