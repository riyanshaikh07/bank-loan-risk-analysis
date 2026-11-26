-- Q1. Find the total number of loans, the total loan amount and the average interest rate.
SELECT
    COUNT(loan_id) AS total_loans,
    SUM(loan_amount) AS total_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate
FROM loans;

-- Q2. For each loan type, show the number of loans and the total loan amount.
SELECT
    loan_type,
    COUNT(loan_id) AS loan_count,
    SUM(loan_amount) AS total_amount
FROM loans
GROUP BY loan_type;

-- Q3. Find the overall default rate (%) of the bank.
SELECT
    ROUND(SUM(CASE WHEN loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate
FROM loans;

-- Q4. For each loan type, show the default rate (%), highest first.
SELECT
    loan_type,
    ROUND(SUM(CASE WHEN loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate
FROM loans
GROUP BY loan_type
ORDER BY default_rate DESC;

-- Q5. Group customers into credit score bands (<600, 600-699, 700-799, 800+) and show the default rate of each band.
SELECT
    CASE
        WHEN c.credit_score IS NULL THEN 'Unknown'
        WHEN c.credit_score < 600 THEN '<600'
        WHEN c.credit_score < 700 THEN '600-699'
        WHEN c.credit_score < 800 THEN '700-799'
        ELSE '800+'
    END AS credit_band,
    ROUND(SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate
FROM loans l
JOIN customers c ON l.customer_id = c.customer_id
GROUP BY credit_band;

-- Q6. Find the customers who have never taken a loan.
SELECT
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN loans l ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL;

-- Q7. For each city, show the total loan amount and the default rate (%).
SELECT
    c.city,
    SUM(l.loan_amount) AS total_loan_amount,
    ROUND(SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate
FROM customers c
JOIN loans l ON l.customer_id = c.customer_id
GROUP BY c.city;

-- Q8. For each employment type, show the average income and the default rate (%). Show NULL employment type as 'Unknown'.
SELECT
    COALESCE(c.employment_type, 'Unknown') AS employment_type,
    ROUND(AVG(c.annual_income), 2) AS avg_income,
    ROUND(SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
GROUP BY COALESCE(c.employment_type, 'Unknown');

-- Q9. For each branch, show the default rate (%) and rank the branches by it (lowest default rate = rank 1).
SELECT
    b.branch_name,
    ROUND(SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS default_rate,
    DENSE_RANK() OVER (
        ORDER BY ROUND(SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)
    ) AS branch_rank
FROM branches b
JOIN customers c ON b.branch_id = c.branch_id
JOIN loans l ON c.customer_id = l.customer_id
GROUP BY b.branch_name;

-- Q10. For each month, show the total disbursed amount and its running total.
WITH monthly AS (
    SELECT
        EXTRACT(YEAR FROM disbursal_date) AS year,
        EXTRACT(MONTH FROM disbursal_date) AS month,
        SUM(loan_amount) AS monthly_disbursed
    FROM loans
    GROUP BY EXTRACT(YEAR FROM disbursal_date), EXTRACT(MONTH FROM disbursal_date)
)
SELECT
    year,
    month,
    monthly_disbursed,
    SUM(monthly_disbursed) OVER (ORDER BY year, month) AS running_total
FROM monthly
ORDER BY year, month;
