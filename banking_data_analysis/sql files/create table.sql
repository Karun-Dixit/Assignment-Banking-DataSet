CREATE TABLE banking_data (
    customer_id INT,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    account_type VARCHAR(50),
    account_balance NUMERIC(12,2),
    loan_amount NUMERIC(12,2),
    loan_type VARCHAR(50),
    credit_score INT,
    account_open_year INT,
    transaction_count INT,
    monthly_income NUMERIC(12,2),
    employment_status VARCHAR(50),
    branch VARCHAR(50),
    account_status VARCHAR(20)
);

SELECT * FROM banking_data;