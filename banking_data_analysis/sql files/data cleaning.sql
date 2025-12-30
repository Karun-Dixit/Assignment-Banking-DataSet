-- Data cleaning

-- Deleting null customer_id
DELETE FROM banking_data
WHERE customer_id IS NULL;

SELECT customer_id FROM banking_data
LIMIT 10;


-- Updating negative and null age with the mean
UPDATE banking_data
SET age = (SELECT AVG(age) FROM banking_data WHERE age > 0)
WHERE age IS NULL OR age <= 0;

SELECT age FROM banking_data;


-- Updating gender with proper names
UPDATE banking_data
SET gender = 'Male'
WHERE gender ILIKE 'male' OR gender = 'M';

UPDATE banking_data
SET gender = 'Female'
WHERE gender ILIKE 'female' OR gender = 'F';

UPDATE banking_data
SET gender = 'Unknown'
WHERE gender IS NULL OR gender = '' OR gender ~ '^\s*$' OR gender ILIKE 'unknown';

SELECT gender, COUNT(*) AS count
FROM banking_data
GROUP BY gender;


--Updating city with proper names
UPDATE banking_data
SET city = INITCAP(city)
WHERE city IS NOT NULL;

UPDATE banking_data
SET city = 'Kathmandu'
WHERE city ILIKE 'ktm';

UPDATE banking_data
SET city = 'Pokhara'
WHERE city ILIKE 'Pokhra';

UPDATE banking_data
SET city = 'Unknown'
WHERE city IS NULL OR city = '' OR city ~ '^\s*$';

SELECT city, COUNT(*) AS count
FROM banking_data
GROUP BY city;


--Updating account type with proper status
UPDATE banking_data
SET account_type = INITCAP(account_type)
WHERE account_type IS NOT NULL;

UPDATE banking_data
SET account_type = 'Fixed'
WHERE account_type ILIKE 'FD';

UPDATE banking_data
SET account_type = 'Savings'
WHERE account_type ILIKE 'Saving';

UPDATE banking_data
SET account_type = 'Unknown'
WHERE account_type IS NULL OR account_type = '' OR account_type ~ '^\s*$';

SELECT account_type, COUNT(*) AS count
FROM banking_data
GROUP BY account_type;


--Updating account balance by removing null values and replacing with the mean value
UPDATE banking_data
SET account_balance = (SELECT AVG(account_balance) FROM banking_data WHERE account_balance IS NOT NULL)
WHERE account_balance IS NULL;

SELECT account_balance, COUNT(*) AS count
FROM banking_data
GROUP BY account_balance
ORDER BY account_balance;


--Updating loan amount by removing null and negative values and replacing with the mean value
UPDATE banking_data
SET loan_amount = (SELECT AVG(loan_amount) FROM banking_data WHERE loan_amount > 0)
WHERE loan_amount < 0;

UPDATE banking_data
SET loan_amount = (SELECT AVG(loan_amount) FROM banking_data WHERE loan_amount > 0)
WHERE loan_amount IS NULL;

SELECT loan_amount, COUNT(*) AS count
FROM banking_data
GROUP BY loan_amount
ORDER BY loan_amount;


--Updating loan type with proper status
UPDATE banking_data
SET loan_type = INITCAP(loan_type)
WHERE loan_type IS NOT NULL;

UPDATE banking_data
SET loan_type = 'Education'
WHERE loan_type ILIKE 'Edu';

UPDATE banking_data
SET loan_type = 'Home Loan'
WHERE loan_type ILIKE 'Home' OR loan_type ILIKE 'Home Loan';

UPDATE banking_data
SET loan_type = 'Personal'
WHERE loan_type ILIKE 'Personal';

UPDATE banking_data
SET loan_type = 'Auto'
WHERE loan_type ILIKE 'Auto';

UPDATE banking_data
SET loan_type = 'Unknown'
WHERE loan_type IS NULL OR loan_type = '' OR loan_type ~ '^\s*$';

SELECT loan_type, COUNT(*) AS count
FROM banking_data
GROUP BY loan_type;


--Updating credit score by removing null values and replacing with the mean value
SELECT *
FROM banking_data
WHERE credit_score < 300 OR credit_score > 900 OR credit_score IS NULL;

UPDATE banking_data
SET credit_score = (
    SELECT AVG(credit_score) 
    FROM banking_data 
    WHERE credit_score >= 300 AND credit_score <= 900
)
WHERE credit_score < 300 OR credit_score > 900 OR credit_score IS NULL;

SELECT credit_score, COUNT(*) AS count
FROM banking_data
GROUP BY credit_score
ORDER BY credit_score;


--Updating account open year by removing invalid year null values and replacing with the mean value
SELECT *
FROM banking_data
WHERE account_open_year < 1990 OR account_open_year > 2025 OR account_open_year IS NULL;

UPDATE banking_data
SET account_open_year = (
    SELECT ROUND(AVG(account_open_year))
    FROM banking_data
    WHERE account_open_year >= 1990 AND account_open_year <= 2025
)
WHERE account_open_year < 1990 OR account_open_year > 2025 OR account_open_year IS NULL;

SELECT account_open_year, COUNT(*) AS count
FROM banking_data
GROUP BY account_open_year
ORDER BY account_open_year;


--Updating transaction count by removing null values and replacing with the mean value
SELECT *
FROM banking_data
WHERE transaction_count IS NULL OR transaction_count < 0;

UPDATE banking_data
SET transaction_count = (
    SELECT ROUND(AVG(transaction_count))
    FROM banking_data
    WHERE transaction_count >= 0
)
WHERE transaction_count IS NULL OR transaction_count < 0;

SELECT transaction_count, COUNT(*) AS count
FROM banking_data
GROUP BY transaction_count
ORDER BY transaction_count;


--Updating monthly income by removing null values and replacing with the mean value
SELECT *
FROM banking_data
WHERE monthly_income IS NULL OR monthly_income < 0;

UPDATE banking_data
SET monthly_income = (
    SELECT AVG(monthly_income)
    FROM banking_data
    WHERE monthly_income >= 0
)
WHERE monthly_income IS NULL OR monthly_income < 0;

SELECT monthly_income, COUNT(*) AS count
FROM banking_data
GROUP BY monthly_income
ORDER BY monthly_income;


--Updating empoyed status by removing null values and replacing with unknown
UPDATE banking_data
SET employment_status = 'Unknown'
WHERE employment_status IS NULL OR employment_status = '' OR employment_status ~ '^\s*$';

SELECT employment_status, COUNT(*) AS count
FROM banking_data
GROUP BY employment_status;


--Updating branch by removing null values and replacing with proper name
UPDATE banking_data
SET branch = 'Kathmandu'
WHERE branch ILIKE 'Kath' OR branch ILIKE 'KTM';

UPDATE banking_data
SET branch = 'Pokhara'
WHERE branch ILIKE 'Pok' OR branch ILIKE 'PKR';

UPDATE banking_data
SET branch = 'Lalitpur'
WHERE branch ILIKE 'LTP';

UPDATE banking_data
SET branch = 'Biratnagar'
WHERE branch ILIKE 'BRG';

UPDATE banking_data
SET branch = 'Unknown'
WHERE branch IS NULL OR branch = '' OR branch ~ '^\s*$';

SELECT branch, COUNT(*) AS count
FROM banking_data
GROUP BY branch;


--Updating account status by removing null values and replacing with proper status
UPDATE banking_data
SET account_status = INITCAP(account_status)
WHERE account_status IS NOT NULL;

UPDATE banking_data
SET account_status = 'Unknown'
WHERE account_status IS NULL OR account_status = '' OR account_status ~ '^\s*$';

SELECT account_status, COUNT(*) AS count
FROM banking_data
GROUP BY account_status;



SELECT * FROM banking_data;

