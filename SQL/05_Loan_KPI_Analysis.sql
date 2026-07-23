/*
Project : Bank Loan Data Analysis
Purpose : Business KPI Analysis
*/

USE bank_loan_analysis;

-- Total Loan Applications

SELECT
COUNT(id) AS total_loan_applications
FROM finance;

-- Total Funded Amount

SELECT
ROUND(SUM(funded_amnt),2) AS total_funded_amount
FROM finance;

-- Total Amount Received

SELECT
ROUND(SUM(total_pymnt),2) AS total_amount_received
FROM finance;

-- Average Interest Rate

SELECT
ROUND(AVG(int_rate),2) AS average_interest_rate
FROM finance;

-- Average Debt-to-Income Ratio

SELECT
ROUND(AVG(dti),2) AS average_dti
FROM finance;

-- Total Good Loans

SELECT
COUNT(*) AS good_loans
FROM finance
WHERE loan_status='Fully Paid';

-- Total Bad Loans

SELECT
COUNT(*) AS bad_loans
FROM finance
WHERE loan_status='Charged Off';

-- Good Loan Percentage

SELECT
ROUND(
COUNT(CASE WHEN loan_status='Fully Paid' THEN 1 END)
*100.0/COUNT(*),2
) AS good_loan_percentage
FROM finance;

-- Bad Loan Percentage

SELECT
ROUND(
COUNT(CASE WHEN loan_status='Charged Off' THEN 1 END)
*100.0/COUNT(*),2
) AS bad_loan_percentage
FROM finance;

-- Loan Applications by Loan Status

SELECT
loan_status,
COUNT(*) AS applications
FROM finance
GROUP BY loan_status
ORDER BY applications DESC;

-- Funded Amount by Loan Status

SELECT
loan_status,
ROUND(SUM(funded_amnt),2) AS funded_amount
FROM finance
GROUP BY loan_status
ORDER BY funded_amount DESC;

-- Amount Received by Loan Status

SELECT
loan_status,
ROUND(SUM(total_pymnt),2) AS amount_received
FROM finance
GROUP BY loan_status
ORDER BY amount_received DESC;

-- Monthly Loan Applications

SELECT
DATE_FORMAT(STR_TO_DATE(issue_d,'%b-%Y'),'%Y-%m') AS month,
COUNT(*) AS loan_applications
FROM finance
GROUP BY month
ORDER BY month;

-- Monthly Funded Amount

SELECT
DATE_FORMAT(STR_TO_DATE(issue_d,'%b-%Y'),'%Y-%m') AS month,
ROUND(SUM(funded_amnt),2) AS funded_amount
FROM finance
GROUP BY month
ORDER BY month;

-- Monthly Amount Received

SELECT
DATE_FORMAT(STR_TO_DATE(issue_d,'%b-%Y'),'%Y-%m') AS month,
ROUND(SUM(total_pymnt),2) AS amount_received
FROM finance
GROUP BY month
ORDER BY month;

-- Loan Applications by State

SELECT
addr_state,
COUNT(*) AS total_loans
FROM finance
GROUP BY addr_state
ORDER BY total_loans DESC;

-- Loan Applications by Purpose

SELECT
purpose,
COUNT(*) AS total_loans
FROM finance
GROUP BY purpose
ORDER BY total_loans DESC;

-- Loan Applications by Grade

SELECT
grade,
COUNT(*) AS total_loans
FROM finance
GROUP BY grade
ORDER BY grade;

-- Loan Applications by Home Ownership

SELECT
home_ownership,
COUNT(*) AS total_loans
FROM finance
GROUP BY home_ownership
ORDER BY total_loans DESC;

-- Average Loan Amount by Grade

SELECT
grade,
ROUND(AVG(loan_amnt),2) AS average_loan_amount
FROM finance
GROUP BY grade
ORDER BY grade;

-- Average Interest Rate by Grade

SELECT
grade,
ROUND(AVG(int_rate),2) AS average_interest_rate
FROM finance
GROUP BY grade
ORDER BY grade;

-- Average Annual Income by Grade

SELECT
grade,
ROUND(AVG(annual_inc),2) AS average_annual_income
FROM finance
GROUP BY grade
ORDER BY grade;

-- Outstanding Principal by Loan Status

SELECT
loan_status,
ROUND(SUM(`Outstanding Principal`),2) AS outstanding_principal
FROM finance
GROUP BY loan_status
ORDER BY outstanding_principal DESC;

-- Recovery Amount by Loan Status

SELECT
loan_status,
ROUND(SUM(recoveries),2) AS recovery_amount
FROM finance
GROUP BY loan_status
ORDER BY recovery_amount DESC;

-- Top 10 States by Funded Amount

SELECT
addr_state,
ROUND(SUM(funded_amnt),2) AS funded_amount
FROM finance
GROUP BY addr_state
ORDER BY funded_amount DESC
LIMIT 10;

-- Top 10 Purposes by Funded Amount

SELECT
purpose,
ROUND(SUM(funded_amnt),2) AS funded_amount
FROM finance
GROUP BY purpose
ORDER BY funded_amount DESC
LIMIT 10;