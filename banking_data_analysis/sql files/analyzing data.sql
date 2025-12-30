-- Observing the data

SELECT customer_id, COUNT(*) 
FROM banking_data
GROUP BY customer_id
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE age IS NULL OR age < 0) AS invalid_age,
    COUNT(*) FILTER (WHERE gender IS NULL OR gender = '' OR gender ~ '^\s*$') AS missing_gender,
    COUNT(*) FILTER (WHERE account_balance IS NULL) AS missing_balance,
    COUNT(*) FILTER (WHERE loan_amount IS NULL) AS missing_loan
FROM banking_data;
