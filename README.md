# Bank Loan Analysis Dashboard

## Project Overview

This project analyzes a bank loan portfolio to understand lending performance, borrower behavior, repayment trends, and credit risk.

The objective is to transform raw loan data into meaningful business insights using SQL and Power BI.

The project follows an end-to-end analytics workflow:

- Data Import
- Data Validation
- Data Cleaning
- SQL Analysis
- Data Modeling
- Dashboard Development
- Business Insights


## Business Questions

The analysis focuses on:

- How many loans were issued?
- What is the total funded amount?
- How much money has been received?
- What percentage of loans are good vs bad?
- Which loan grades have higher risk?
- Which states have higher loan activity?
- What factors contribute to loan defaults?


# Tools Used

## SQL (MySQL)

Used for:

- Data preparation
- Data validation
- Data cleaning
- KPI calculations
- Advanced analysis
- Creating analytical views


## Power BI

Used for:

- Data modeling
- DAX calculations
- Interactive dashboards
- Business reporting


## Excel

Used for:

- Initial data inspection
- Data understanding


# Dataset

The dataset used for this project is the Lending Club Loan Dataset.

Source:

https://www.kaggle.com/datasets/wordsforthewise/lending-club


The dataset contains information about:

- Loan amount
- Interest rate
- Borrower information
- Loan status
- Payment history
- Credit history
- Loan performance


# Project Structure


Bank Loan Analysis

│
├── Dataset
│
├── SQL
│ ├── 01_Setup_Database.sql
│ ├── 02_Check_Data_Quality.sql
│ ├── 03_Prepare_Data.sql
│ ├── 04_Merge_Loan_Datasets.sql
│ ├── 05_Loan_KPI_Analysis.sql
│ ├── 06_Advanced_SQL_Analysis.sql
│ └── 07_Final_Analysis_View.sql
│
├── Power BI
│
├── Dashboard Images
│
└── README.md



# SQL Workflow

## 1. Database Setup

Created database tables and imported raw loan datasets.


## 2. Data Validation

Performed:

- Row count checks
- Duplicate checks
- Missing value analysis
- Data range validation


## 3. Data Cleaning

Performed:

- Data type corrections
- Date conversion
- Blank value handling
- Text standardization


## 4. Data Analysis

Created SQL queries for:

- Loan KPIs
- Loan status analysis
- Grade analysis
- Purpose analysis
- State analysis
- Risk analysis


## 5. Advanced SQL

Used:

- Window Functions
- Ranking
- Running totals
- CTEs
- Analytical calculations


# Dashboard Pages

## Executive Dashboard

Shows:

- Total Loan Applications
- Total Funded Amount
- Total Received Amount
- Average Interest Rate
- Loan Trends


## Loan Analysis Dashboard

Includes:

- Loan distribution
- Loan purpose analysis
- Grade analysis
- State performance


## Customer Analysis Dashboard

Includes:

- Borrower profile
- Income analysis
- Employment analysis


## Risk Analysis Dashboard

Includes:

- Charged-off loans
- Default analysis
- Delinquency analysis
- Recovery analysis


# Key Skills Demonstrated

- SQL Data Analysis
- Data Cleaning
- Data Validation
- Power BI Dashboard Development
- DAX Measures
- Financial Analytics
- Risk Analysis
- Business Intelligence


# Author

Anamika Nair
