--Some analysis from the cleaned data (excluding 'unkown' value from all of them)

--Gender Analysis
SELECT gender, COUNT(*) AS num_customers
FROM banking_data
WHERE gender <> 'Unknown'
GROUP BY gender;


--Age Distribution
SELECT age, COUNT(*) AS num_customers
FROM banking_data
GROUP BY age
ORDER BY age;


--City Analysis
SELECT city, COUNT(*) AS num_customers
FROM banking_data
WHERE city <> 'Unknown'
GROUP BY city
ORDER BY num_customers DESC;


--Account Type Distribution
SELECT account_type, COUNT(*) AS num_customers
FROM banking_data
WHERE account_type <> 'Unknown'
GROUP BY account_type;


--Loan Analysis

--Loan type distribution
SELECT loan_type, COUNT(*) AS num_customers
FROM banking_data
WHERE loan_type <> 'Unknown'
GROUP BY loan_type;

--Average loan amount by loan type
SELECT loan_type, ROUND(AVG(loan_amount),2) AS avg_loan
FROM banking_data
WHERE loan_type <> 'Unknown'
GROUP BY loan_type;


--Branch Performance

--Number of customers per branch
SELECT branch, COUNT(*) AS num_customers
FROM banking_data
WHERE branch <> 'Unknown'
GROUP BY branch;

--Average balance per branch
SELECT branch, ROUND(AVG(account_balance),2) AS avg_balance
FROM banking_data
WHERE branch <> 'Unknown'
GROUP BY branch;


--Monthly Income vs Account Balance
SELECT monthly_income, AVG(account_balance) AS avg_balance
FROM banking_data
WHERE monthly_income IS NOT NULL
GROUP BY monthly_income
ORDER BY monthly_income;


--Loan by age
SELECT 
  CASE 
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+' 
  END AS age_group,
  COUNT(*) AS num_loans
FROM banking_data
WHERE loan_amount > 0
GROUP BY age_group
ORDER BY age_group;


--Credit Score distribution
SELECT account_type, 
       CASE 
         WHEN credit_score BETWEEN 300 AND 499 THEN 'Poor'
         WHEN credit_score BETWEEN 500 AND 649 THEN 'Fair'
         WHEN credit_score BETWEEN 650 AND 749 THEN 'Good'
         WHEN credit_score BETWEEN 750 AND 850 THEN 'Very Good'
         ELSE 'Excellent' 
       END AS credit_category,
       COUNT(*) AS num_customers
FROM banking_data
WHERE account_type <> 'Unknown'
GROUP BY account_type, credit_category
ORDER BY account_type, credit_category;


