/*
Project : Bank Loan Data Analysis
Purpose : Advanced SQL Analysis using Window Functions
*/

USE bank_loan_analysis;

-- Rank states by total funded amount

SELECT
    addr_state,
    ROUND(SUM(funded_amnt),2) AS funded_amount,
    RANK() OVER(
        ORDER BY SUM(funded_amnt) DESC
    ) AS state_rank
FROM finance
GROUP BY addr_state;

-- Rank loan grades by average interest rate

SELECT
    grade,
    ROUND(AVG(int_rate),2) AS average_interest_rate,
    DENSE_RANK() OVER(
        ORDER BY AVG(int_rate) DESC
    ) AS interest_rank
FROM finance
GROUP BY grade;

-- Rank customers by annual income

SELECT
    id,
    annual_inc,
    ROW_NUMBER() OVER(
        ORDER BY annual_inc DESC
    ) AS income_rank
FROM finance;

-- Running total of funded amount by issue month

SELECT
    DATE_FORMAT(
        STR_TO_DATE(issue_d,'%b-%Y'),
        '%Y-%m'
    ) AS loan_month,

    SUM(funded_amnt) AS monthly_funded,

    SUM(SUM(funded_amnt))
    OVER(
        ORDER BY DATE_FORMAT(
            STR_TO_DATE(issue_d,'%b-%Y'),
            '%Y-%m'
        )
    ) AS cumulative_funded

FROM finance
GROUP BY loan_month;

-- Running total of received amount

SELECT
    DATE_FORMAT(
        STR_TO_DATE(issue_d,'%b-%Y'),
        '%Y-%m'
    ) AS loan_month,

    SUM(total_pymnt) AS monthly_received,

    SUM(SUM(total_pymnt))
    OVER(
        ORDER BY DATE_FORMAT(
            STR_TO_DATE(issue_d,'%b-%Y'),
            '%Y-%m'
        )
    ) AS cumulative_received

FROM finance
GROUP BY loan_month;

-- Compare loan amount with state average

SELECT
    id,
    addr_state,
    loan_amnt,

    ROUND(
        AVG(loan_amnt)
        OVER(PARTITION BY addr_state),
        2
    ) AS state_average_loan

FROM finance;

-- Highest funded loan within each state

SELECT *

FROM
(
    SELECT

        id,
        addr_state,
        funded_amnt,

        ROW_NUMBER()
        OVER(
            PARTITION BY addr_state
            ORDER BY funded_amnt DESC
        ) AS row_num

    FROM finance

) ranked

WHERE row_num = 1;

-- Average funded amount by grade

SELECT

    id,
    grade,
    funded_amnt,

    ROUND(
        AVG(funded_amnt)
        OVER(PARTITION BY grade),
        2
    ) AS average_grade_funding

FROM finance;

-- Percentage contribution of each state

SELECT

    addr_state,

    ROUND(SUM(funded_amnt),2) AS funded_amount,

    ROUND(
        SUM(funded_amnt)
        *100 /
        SUM(SUM(funded_amnt)) OVER(),
        2
    ) AS contribution_percentage

FROM finance

GROUP BY addr_state

ORDER BY contribution_percentage DESC;

-- Quartile analysis of loan amount

SELECT

    id,

    loan_amnt,

    NTILE(4)
    OVER(
        ORDER BY loan_amnt DESC
    ) AS loan_quartile

FROM finance;

-- Previous month's funded amount

SELECT

    DATE_FORMAT(
        STR_TO_DATE(issue_d,'%b-%Y'),
        '%Y-%m'
    ) AS loan_month,

    SUM(funded_amnt) AS funded_amount,

    LAG(SUM(funded_amnt))
    OVER(
        ORDER BY DATE_FORMAT(
            STR_TO_DATE(issue_d,'%b-%Y'),
            '%Y-%m'
        )
    ) AS previous_month

FROM finance

GROUP BY loan_month;

-- Next month's funded amount

SELECT

    DATE_FORMAT(
        STR_TO_DATE(issue_d,'%b-%Y'),
        '%Y-%m'
    ) AS loan_month,

    SUM(funded_amnt) AS funded_amount,

    LEAD(SUM(funded_amnt))
    OVER(
        ORDER BY DATE_FORMAT(
            STR_TO_DATE(issue_d,'%b-%Y'),
            '%Y-%m'
        )
    ) AS next_month

FROM finance

GROUP BY loan_month;