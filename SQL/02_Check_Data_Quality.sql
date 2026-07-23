/*
Project : Bank Loan Data Analysis
Purpose : Validate the raw data before cleaning
*/

USE bank_loan_analysis;

-- Check total records

SELECT COUNT(*) AS total_records
FROM finance_1;

SELECT COUNT(*) AS total_records
FROM finance_2;

-- Check duplicate Loan IDs

SELECT
    id,
    COUNT(*) AS duplicate_count
FROM finance_1
GROUP BY id
HAVING COUNT(*) > 1;

SELECT
    id,
    COUNT(*) AS duplicate_count
FROM finance_2
GROUP BY id
HAVING COUNT(*) > 1;

-- Check missing values in finance_1

SELECT
COUNT(*) AS total_rows,

COUNT(id) AS id_not_null,

COUNT(loan_amnt) AS loan_amount_not_null,

COUNT(funded_amnt) AS funded_amount_not_null,

COUNT(int_rate) AS interest_rate_not_null,

COUNT(annual_inc) AS annual_income_not_null,

COUNT(issue_d) AS issue_date_not_null,

COUNT(loan_status) AS loan_status_not_null,

COUNT(addr_state) AS state_not_null

FROM finance_1;

-- Check missing values in finance_2

SELECT
COUNT(*) AS total_rows,

COUNT(id) AS id_not_null,

COUNT(`First Credit Date`) AS first_credit_date_not_null,

COUNT(`Outstanding Principal`) AS outstanding_principal_not_null,

COUNT(total_pymnt) AS total_payment_not_null,

COUNT(recoveries) AS recoveries_not_null

FROM finance_2;

-- Check blank values

SELECT
SUM(CASE WHEN emp_title='' OR emp_title IS NULL THEN 1 ELSE 0 END) AS blank_emp_title,

SUM(CASE WHEN title='' OR title IS NULL THEN 1 ELSE 0 END) AS blank_title,

SUM(CASE WHEN purpose='' OR purpose IS NULL THEN 1 ELSE 0 END) AS blank_purpose

FROM finance_1;

-- Check loan amount range

SELECT
MIN(loan_amnt) AS minimum_loan_amount,
MAX(loan_amnt) AS maximum_loan_amount
FROM finance_1;

-- Check annual income range

SELECT
MIN(annual_inc) AS minimum_income,
MAX(annual_inc) AS maximum_income
FROM finance_1;

-- Check interest rate range

SELECT
MIN(int_rate) AS minimum_interest_rate,
MAX(int_rate) AS maximum_interest_rate
FROM finance_1;

-- Check Debt-to-Income Ratio

SELECT
MIN(dti) AS minimum_dti,
MAX(dti) AS maximum_dti
FROM finance_1;

-- Check loan status values

SELECT
loan_status,
COUNT(*) AS total_loans
FROM finance_1
GROUP BY loan_status
ORDER BY total_loans DESC;

-- Check grade values

SELECT
grade,
COUNT(*) AS total_loans
FROM finance_1
GROUP BY grade
ORDER BY grade;

-- Check home ownership values

SELECT
home_ownership,
COUNT(*) AS total_loans
FROM finance_1
GROUP BY home_ownership
ORDER BY total_loans DESC;

-- Check verification status

SELECT
verification_status,
COUNT(*) AS total_loans
FROM finance_1
GROUP BY verification_status;

-- Check purpose distribution

SELECT
purpose,
COUNT(*) AS total_loans
FROM finance_1
GROUP BY purpose
ORDER BY total_loans DESC;

-- Check state distribution

SELECT
addr_state,
COUNT(*) AS total_loans
FROM finance_1
GROUP BY addr_state
ORDER BY total_loans DESC;

-- Validate finance_2 numeric columns

SELECT
MIN(`Delinquency (2 Years)`) AS min_delinquency,
MAX(`Delinquency (2 Years)`) AS max_delinquency,

MIN(`Inquiries Last 6 Months`) AS min_inquiries,
MAX(`Inquiries Last 6 Months`) AS max_inquiries,

MIN(open_acc) AS min_open_accounts,
MAX(open_acc) AS max_open_accounts,

MIN(pub_rec) AS min_public_records,
MAX(pub_rec) AS max_public_records,

MIN(`Outstanding Principal`) AS min_outstanding,
MAX(`Outstanding Principal`) AS max_outstanding

FROM finance_2;

-- Preview data

SELECT *
FROM finance_1
LIMIT 10;

SELECT *
FROM finance_2
LIMIT 10;