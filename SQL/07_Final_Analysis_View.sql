/*
Project : Bank Loan Data Analysis
Purpose : Create reusable views for reporting and dashboarding
*/

USE bank_loan_analysis;

-- View 1 : Complete Loan Analysis

DROP VIEW IF EXISTS vw_loan_analysis;

CREATE VIEW vw_loan_analysis AS

SELECT

    id,
    loan_amnt,
    funded_amnt,
    funded_amnt_inv,
    term,
    int_rate,
    installment,
    grade,
    sub_grade,
    home_ownership,
    annual_inc,
    verification_status,
    issue_d,
    loan_status,
    purpose,
    addr_state,
    dti,

    `Delinquency (2 Years)`,
    `Inquiries Last 6 Months`,
    open_acc,
    pub_rec,
    `Revolving Balance`,
    revol_util,
    total_acc,
    `Outstanding Principal`,
    total_pymnt,
    recoveries,
    first_credit_date,
    last_payment_date,
    next_payment_date,
    last_credit_pull_date

FROM finance;

-- View 2 : Monthly Loan Summary

DROP VIEW IF EXISTS vw_monthly_summary;

CREATE VIEW vw_monthly_summary AS

SELECT

    DATE_FORMAT(
        STR_TO_DATE(issue_d,'%b-%Y'),
        '%Y-%m'
    ) AS loan_month,

    COUNT(id) AS total_loans,

    SUM(funded_amnt) AS total_funded_amount,

    SUM(total_pymnt) AS total_amount_received,

    AVG(int_rate) AS average_interest_rate,

    AVG(dti) AS average_dti

FROM finance

GROUP BY loan_month;

-- View 3 : State Performance

DROP VIEW IF EXISTS vw_state_performance;

CREATE VIEW vw_state_performance AS

SELECT

    addr_state,

    COUNT(id) AS total_loans,

    SUM(funded_amnt) AS funded_amount,

    SUM(total_pymnt) AS amount_received,

    SUM(`Outstanding Principal`) AS outstanding_principal,

    AVG(int_rate) AS average_interest_rate

FROM finance

GROUP BY addr_state;

-- View 4 : Loan Grade Performance

DROP VIEW IF EXISTS vw_grade_analysis;

CREATE VIEW vw_grade_analysis AS

SELECT

    grade,

    COUNT(id) AS total_loans,

    SUM(funded_amnt) AS funded_amount,

    SUM(total_pymnt) AS amount_received,

    AVG(int_rate) AS average_interest_rate,

    AVG(dti) AS average_dti

FROM finance

GROUP BY grade;

-- View 5 : Loan Purpose Analysis

DROP VIEW IF EXISTS vw_purpose_analysis;

CREATE VIEW vw_purpose_analysis AS

SELECT

    purpose,

    COUNT(id) AS total_loans,

    SUM(funded_amnt) AS funded_amount,

    SUM(total_pymnt) AS amount_received,

    AVG(loan_amnt) AS average_loan_amount

FROM finance

GROUP BY purpose;

-- View 6 : Loan Status Summary

DROP VIEW IF EXISTS vw_loan_status_summary;

CREATE VIEW vw_loan_status_summary AS

SELECT

    loan_status,

    COUNT(id) AS total_loans,

    SUM(funded_amnt) AS funded_amount,

    SUM(total_pymnt) AS amount_received,

    SUM(recoveries) AS recovery_amount,

    SUM(`Outstanding Principal`) AS outstanding_principal

FROM finance

GROUP BY loan_status;

-- Verify Views

SELECT * FROM vw_loan_analysis LIMIT 10;

SELECT * FROM vw_monthly_summary;

SELECT * FROM vw_state_performance;

SELECT * FROM vw_grade_analysis;

SELECT * FROM vw_purpose_analysis;

SELECT * FROM vw_loan_status_summary;