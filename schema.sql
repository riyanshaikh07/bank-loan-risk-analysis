-- Bank Loan Risk Analysis | PostgreSQL
CREATE TABLE branches (
  branch_id INT PRIMARY KEY, branch_name VARCHAR(50), city VARCHAR(30));

CREATE TABLE customers (
  customer_id INT PRIMARY KEY, customer_name VARCHAR(60), age INT, city VARCHAR(30),
  employment_type VARCHAR(20), annual_income INT, credit_score INT,
  branch_id INT, signup_date DATE);

CREATE TABLE loans (
  loan_id INT PRIMARY KEY, customer_id INT, loan_type VARCHAR(20), loan_amount INT,
  interest_rate DECIMAL(5,2), tenure_months INT, disbursal_date DATE,
  loan_status VARCHAR(15));   -- Active / Closed / Defaulted

CREATE TABLE repayments (
  payment_id INT PRIMARY KEY, loan_id INT, due_date DATE, paid_date DATE,
  emi_amount INT, payment_status VARCHAR(15));  -- On Time / Late / Missed

