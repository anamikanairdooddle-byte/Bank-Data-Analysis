/*
Project : Bank Loan Data Analysis
Purpose : Create the database and import raw loan data
*/

CREATE DATABASE IF NOT EXISTS bank_loan_analysis;

USE bank_loan_analysis;

DROP TABLE IF EXISTS finance_1;

CREATE TABLE finance_1
(
    id INT PRIMARY KEY,
    loan_amnt DECIMAL(10,2),
    funded_amnt DECIMAL(10,2),
    funded_amnt_inv DECIMAL(10,2),
    term VARCHAR(20),
    int_rate DECIMAL(5,2),
    installment DECIMAL(10,2),
    grade VARCHAR(5),
    sub_grade VARCHAR(10),
    emp_title VARCHAR(255),
    emp_length VARCHAR(50),
    home_ownership VARCHAR(50),
    annual_inc DECIMAL(15,2),
    verification_status VARCHAR(50),
    issue_d VARCHAR(20),
    loan_status VARCHAR(50),
    purpose VARCHAR(100),
    title VARCHAR(255),
    addr_state VARCHAR(50),
    dti DECIMAL(6,2)
);

DROP TABLE IF EXISTS finance_2;

CREATE TABLE finance_2
(
    id INT PRIMARY KEY,
    `Delinquency (2 Years)` INT,
    `First Credit Date` VARCHAR(30),
    `Inquiries Last 6 Months` INT,
    mths_since_last_delinq INT,
    mths_since_last_record INT,
    open_acc INT,
    pub_rec INT,
    `Revolving Balance` DECIMAL(15,2),
    revol_util DECIMAL(6,2),
    total_acc INT,
    initial_list_status VARCHAR(20),
    `Outstanding Principal` DECIMAL(15,2),
    out_prncp_inv DECIMAL(15,2),
    total_pymnt DECIMAL(15,2),
    total_pymnt_inv DECIMAL(15,2),
    total_rec_prncp DECIMAL(15,2),
    total_rec_int DECIMAL(15,2),
    total_rec_late_fee DECIMAL(15,2),
    recoveries DECIMAL(15,2),
    collection_recovery_fee DECIMAL(15,2),
    last_pymnt_d VARCHAR(30),
    next_pymnt_d VARCHAR(30),
    last_credit_pull_d VARCHAR(30)
);


SELECT COUNT(*) AS finance1_records
FROM finance_1;

SELECT COUNT(*) AS finance2_records
FROM finance_2;

SELECT *
FROM finance_1
LIMIT 5;

SELECT *
FROM finance_2
LIMIT 5;