# 🏦 Bank Loan Risk Analysis | SQL & Power BI

## 📌 Project Overview

The **Bank Loan Risk Analysis** project focuses on analyzing loan data to understand lending patterns, customer profiles, loan performance, and repayment behavior.

The objective is to identify loan default trends, evaluate risk across different customer segments, and generate meaningful business insights that can help financial institutions make better lending decisions.

This project uses **PostgreSQL for data analysis** and **Power BI for data visualization**.

## 🎯 Business Objectives

- Analyze overall loan distribution and loan amounts.
- Identify default rates across different loan types.
- Understand the relationship between credit scores and loan defaults.
- Analyze loan performance across different cities and branches.
- Evaluate customer risk based on employment type and annual income.
- Track monthly loan disbursement trends.
- Analyze repayment performance and payment behavior.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage and SQL analysis |
| SQL | Data analysis and business insights |
| Power BI | Interactive dashboard and visualization |
| Power Query | Data cleaning and transformation |
| DAX | KPI calculations and measures |
| GitHub | Project documentation and portfolio |

## 📂 Dataset Information

The dataset contains four relational tables:

| Table Name | Description | Records |
|---|---|---:|
| branches | Branch details and locations | 8 |
| customers | Customer demographics and financial information | 2,000 |
| loans | Loan details and loan status | 3,000 |
| repayments | EMI payment and repayment records | 49,315 |

**Total Records:** 54,323

### Database Schema

**1. branches**
- branch_id
- branch_name
- city

**2. customers**
- customer_id
- customer_name
- age
- city
- employment_type
- annual_income
- credit_score
- branch_id
- signup_date

**3. loans**
- loan_id
- customer_id
- loan_type
- loan_amount
- interest_rate
- tenure_months
- disbursal_date
- loan_status

**4. repayments**
- payment_id
- loan_id
- due_date
- paid_date
- emi_amount
- payment_status

### Table Relationships

- branches → customers (One-to-Many)
- customers → loans (One-to-Many)
- loans → repayments (One-to-Many)

## 🔍 Data Cleaning & Preparation

The dataset was explored and prepared before analysis.

Key data quality observations:
- 25 missing values in employment_type.
- 40 missing values in credit_score.
- 2,121 missing values in paid_date.
- Checked table structures, records, and relationships.
- Used a single customers table to avoid duplicate customer records.

## 📊 SQL Analysis

The project includes 10 business-focused SQL questions covering:

1. **Overall Loan Summary** – Total loans, total loan amount, and average interest rate.
2. **Loan Type Analysis** – Number of loans and total loan amount by loan type.
3. **Overall Default Rate** – Percentage of loans that are defaulted.
4. **Default Rate by Loan Type** – Identify loan categories with higher default risk.
5. **Credit Score Risk Analysis** – Analyze default rates across credit score bands.
6. **Customers Without Loans** – Identify customers who have not taken any loans using LEFT JOIN.
7. **City-wise Loan Analysis** – Total loan amount and default rate by city.
8. **Employment Type Analysis** – Average annual income and default rate by employment type.
9. **Branch Performance Analysis** – Compare branch default rates using DENSE_RANK().
10. **Monthly Loan Disbursement** – Analyze monthly loan disbursement and cumulative totals using CTEs and window functions.

### SQL Concepts Used

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- CASE WHEN
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK()
- Running Total
- Date-based Analysis
- NULL Handling

## 📈 Power BI Dashboard

**Status: In Progress**

The Power BI dashboard is designed as a single-page interactive report to present key loan and repayment insights.

### Planned Dashboard KPIs

- Total Loans
- Total Loan Amount
- Total Customers
- Default Rate
- Total Payments

### Planned Visualizations

- Loan Status Distribution
- Loan Type Analysis
- Monthly Loan Disbursement Trend
- Default Rate by Credit Score
- Repayment Performance by Payment Status

### Dashboard Filters

- City
- Loan Type
- Loan Status
- Disbursal Year

### Data Model

The Power BI data model follows a relational structure connecting branches, customers, loans, and repayments.

## 💡 Key Business Questions

This project aims to answer questions such as:

- Which loan type has the highest default rate?
- How does credit score affect loan default risk?
- Which city contributes the highest loan amount?
- Which branch has the highest default rate?
- Does employment type have any relationship with loan defaults?
- How does repayment behavior vary across payment statuses?
- How are loan disbursements changing month over month?

## 📁 Project Structure

```text
Bank-Loan-Risk-Analysis/
│
├── Dataset/
│   ├── branches.csv
│   ├── customers.csv
│   ├── loans.csv
│   └── repayments.csv
│
├── SQL/
│   └── bank_loan_analysis.sql
│
├── PowerBI/
│   └── bank_loan_dashboard.pbix
│
├── Dashboard-Screenshots/
│
└── README.md
```

*Folder and file names can be adjusted to match the actual GitHub repository.*

## 🚀 Learning Outcomes

Through this project, I practiced:

- Working with relational databases in PostgreSQL.
- Writing SQL queries to solve business problems.
- Analyzing financial and customer data.
- Using joins, CTEs, and window functions.
- Building KPIs and measures using DAX.
- Creating interactive dashboards in Power BI.
- Translating raw data into actionable business insights.

## 👨‍💻 Author

**Data Analyst | SQL | PostgreSQL | Power BI**

This project is part of my journey to strengthen my data analytics skills through practical, business-oriented projects.
