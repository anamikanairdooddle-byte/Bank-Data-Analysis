/*
Project : Bank Loan Data Analysis
Purpose : Merge finance_1 and finance_2 into a single analysis table
*/

USE bank_loan_analysis;

-- Remove existing table if it already exists

DROP TABLE IF EXISTS finance;

-- Create merged table

CREATE TABLE finance AS

SELECT

    f1.id,
    f1.loan_amnt,
    f1.funded_amnt,
    f1.funded_amnt_inv,
    f1.term,
    f1.int_rate,
    f1.installment,
    f1.grade,
    f1.sub_grade,
    f1.emp_title,
    f1.emp_length,
    f1.home_ownership,
    f1.annual_inc,
    f1.verification_status,
    f1.issue_d,
    f1.loan_status,
    f1.purpose,
    f1.title,
    f1.addr_state,
    f1.dti,

    f2.`Delinquency (2 Years)`,
    f2.first_credit_date,
    f2.`Inquiries Last 6 Months`,
    f2.mths_since_last_delinq,
    f2.mths_since_last_record,
    f2.open_acc,
    f2.pub_rec,
    f2.`Revolving Balance`,
    f2.revol_util,
    f2.total_acc,
    f2.initial_list_status,
    f2.`Outstanding Principal`,
    f2.out_prncp_inv,
    f2.total_pymnt,
    f2.total_pymnt_inv,
    f2.total_rec_prncp,
    f2.total_rec_int,
    f2.total_rec_late_fee,
    f2.recoveries,
    f2.collection_recovery_fee,
    f2.last_payment_date,
    f2.next_payment_date,
    f2.last_credit_pull_date

FROM finance_1 f1

LEFT JOIN finance_2 f2
ON f1.id = f2.id;

-- Verify total records

SELECT COUNT(*) AS total_records
FROM finance;

-- Verify unique Loan IDs

SELECT
COUNT(DISTINCT id) AS unique_loan_ids
FROM finance;

-- Check for duplicate Loan IDs

SELECT
id,
COUNT(*) AS duplicate_count
FROM finance
GROUP BY id
HAVING COUNT(*) > 1;

-- Preview merged dataset

SELECT *
FROM finance
LIMIT 10;

-- Verify important columns

SELECT

COUNT(id) AS loan_id,

COUNT(loan_amnt) AS loan_amount,

COUNT(total_pymnt) AS total_payment,

COUNT(`Outstanding Principal`) AS outstanding_principal,

COUNT(first_credit_date) AS first_credit_date

FROM finance;