/*
Project : Bank Loan Data Analysis
Purpose : Clean and prepare the data for analysis
*/

USE bank_loan_analysis;

-- Remove the unnecessary description column

ALTER TABLE finance_1
DROP COLUMN `desc`;

-- Create proper DATE columns in finance_2

ALTER TABLE finance_2
ADD COLUMN first_credit_date DATE,
ADD COLUMN last_payment_date DATE,
ADD COLUMN next_payment_date DATE,
ADD COLUMN last_credit_pull_date DATE;

-- Convert VARCHAR dates into DATE format

UPDATE finance_2
SET first_credit_date =
STR_TO_DATE(NULLIF(`First Credit Date`,''),'%Y-%m-%d %H:%i:%s');

UPDATE finance_2
SET last_payment_date =
STR_TO_DATE(NULLIF(last_pymnt_d,''),'%Y-%m-%d %H:%i:%s');

UPDATE finance_2
SET next_payment_date =
STR_TO_DATE(NULLIF(next_pymnt_d,''),'%Y-%m-%d %H:%i:%s');

UPDATE finance_2
SET last_credit_pull_date =
STR_TO_DATE(NULLIF(last_credit_pull_d,''),'%Y-%m-%d %H:%i:%s');

-- Verify converted dates

SELECT
COUNT(first_credit_date) AS first_credit_date_records,
COUNT(last_payment_date) AS last_payment_records,
COUNT(next_payment_date) AS next_payment_records,
COUNT(last_credit_pull_date) AS last_credit_pull_records
FROM finance_2;

-- Check for invalid loan amounts

SELECT *
FROM finance_1
WHERE loan_amnt <= 0;

-- Check for invalid annual income

SELECT *
FROM finance_1
WHERE annual_inc <= 0;

-- Check for invalid interest rates

SELECT *
FROM finance_1
WHERE int_rate < 0;

-- Check for invalid DTI

SELECT *
FROM finance_1
WHERE dti < 0;

-- Replace blank employee titles with NULL

UPDATE finance_1
SET emp_title = NULL
WHERE TRIM(emp_title)='';

-- Replace blank titles with NULL

UPDATE finance_1
SET title = NULL
WHERE TRIM(title)='';

-- Standardize text columns

UPDATE finance_1
SET
purpose = TRIM(purpose),
home_ownership = TRIM(home_ownership),
verification_status = TRIM(verification_status),
loan_status = TRIM(loan_status),
grade = TRIM(grade),
sub_grade = TRIM(sub_grade),
addr_state = TRIM(addr_state);

-- Verify no duplicate Loan IDs

SELECT
id,
COUNT(*)
FROM finance_1
GROUP BY id
HAVING COUNT(*)>1;

SELECT
id,
COUNT(*)
FROM finance_2
GROUP BY id
HAVING COUNT(*)>1;

-- Preview cleaned data

SELECT *
FROM finance_1
LIMIT 10;

SELECT *
FROM finance_2
LIMIT 10;