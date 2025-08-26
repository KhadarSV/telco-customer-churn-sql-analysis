CREATE DATABASE telecom_churn;
USE telecom_churn;

CREATE TABLE customers (
	customer_id VARCHAR(50) PRIMARY KEY,
	count INT,
	country VARCHAR(20),
	state VARCHAR(20),
	city VARCHAR(20),
	zipcode INT,
    latitude DECIMAL(10, 6),
	longitude DECIMAL(10, 6),
	gender VARCHAR(10),
    senior_citizen VARCHAR(20),
    partner VARCHAR(3),
    dependents VARCHAR(3),
    tenure_months INT,
    phone_service VARCHAR(3),
    multiple_lines VARCHAR(20),
    internet_service VARCHAR(20),
    online_security VARCHAR(20),
    online_backup VARCHAR(20),
    device_protection VARCHAR(20),
    tech_support VARCHAR(20),
    tv VARCHAR(20),
    movies VARCHAR(20),
    contract VARCHAR(20),
    paperless_billing VARCHAR(3),
    payment_method VARCHAR(50),
    monthly_charges DECIMAL(10,2),
    total_charges DECIMAL(10,2),
    churn_label VARCHAR(3),
    churn_value INT,
    churn_score INT,
    cltv DECIMAL(10,2),
    churn_reason VARCHAR(100)
);

-- =========================================
-- STEP 1: BASIC DATA OVERVIEW
-- =========================================

-- 1. Show all data
SELECT * FROM customers;

-- 2. Check table structure
DESCRIBE customers;

-- 3. Count total rows
SELECT COUNT(*) AS total_records 
FROM customers;

-- 4. Preview first 10 rows
SELECT * 
FROM customers 
LIMIT 10;

-- 5. Check unique values for categorical column
SELECT DISTINCT internet_service 
FROM customers;

SELECT DISTINCT contract 
FROM customers;

SELECT DISTINCT payment_method
FROM customers;

-- =========================================
-- STEP 2: DATA QUALITY CHECKS
-- =========================================

-- 1. Check for duplicates
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 2. Check for nulls
SELECT
	SUM(CASE WHEN tenure_months IS NULL OR tenure_months = '' THEN 1 ELSE 0 END) AS missing_tenure_months,
	SUM(CASE WHEN monthly_charges IS NULL OR monthly_charges = '' THEN 1 ELSE 0 END) AS missing_monthly_charges,
    SUM(CASE WHEN total_charges IS NULL OR total_charges = '' THEN 1 ELSE 0 END) AS missing_total_charges,
    SUM(CASE WHEN churn_label IS NULL OR churn_label = '' THEN 1 ELSE 0 END) AS missing_churn_label,
	SUM(CASE WHEN churn_reason IS NULL OR churn_reason = '' THEN 1 ELSE 0 END) AS missing_churn_reason
FROM customers;

-- =========================================
-- STEP 3: DATA OVERVIEW QUERIES
-- Task: Quick understanding of customer base & churn
-- =========================================

-- 1. Number of churned vs non-churned customers
SELECT churn_label, COUNT(*) AS customer_count FROM customers
GROUP BY churn_label; 

-- 2. Churn rate (percentage)
SELECT
	CONCAT(ROUND(
		(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2), '%') AS churn_rate
FROM customers;

SELECT
	CONCAT(ROUND(
		(SUM(CASE WHEN churn_label = 'No' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2), '%') AS churn_rate
FROM customers;

-- 3. Count of missing churn reason
SELECT COUNT(*) AS missing_churn_reason_count
FROM customers
WHERE churn_reason IS NULL OR churn_reason = '';

-- 4. Numeric ranges for Monthly charges and Total charges
SELECT 
	MIN(monthly_charges) AS min_monthly_charges, MAX(monthly_charges) AS max_monthly_charges,
    MIN(total_charges) AS min_total_charges, MAX(total_charges) AS max_total_charges
FROM customers;

-- =========================================
-- STEP 4: DESCRIPTIVE ANALYTICS
-- Task: Summarize churn patterns based by demographics, services, and account information
-- =========================================

-- 1. Average monthly and total charges by churn label
SELECT churn_label,
	ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(total_charges), 2) AS avg_total_charges
FROM customers
GROUP BY churn_label;

-- 2. Churn rate by contract type
SELECT
	contract,
	CONCAT(ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2), '%') AS churn_rate
FROM customers
GROUP BY contract
ORDER BY churn_rate DESC;

-- 3. Churn rate by internet service type
SELECT
	internet_service,
    CONCAT(ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2), '%') AS churn_rate
FROM customers
GROUP BY internet_service
ORDER BY churn_rate DESC;

-- 4. Average tenure by churn label
SELECT ROUND(AVG(tenure_months), 2) AS avg_tenure_months, churn_label
FROM customers
GROUP BY churn_label;

-- =========================================
-- STEP 5: SEGMENTATION ANALYSIS
-- =========================================

-- 1. Churn rate by payment method with total customers
SELECT
	payment_method, COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    CONCAT(ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2), '%') AS churn_percentage
FROM customers
GROUP BY payment_method
ORDER BY churn_percentage DESC;

-- 2. Churn by senior citizen status
SELECT
	senior_citizen, COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    CONCAT(ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2), '%') AS churn_percentage
FROM customers
GROUP BY senior_citizen
ORDER BY churn_percentage DESC;

-- 3. Churn by number of dependents
SELECT
	dependents, COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    CONCAT(ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2), '%') AS churn_percentage
FROM customers
GROUP BY dependents
ORDER BY churn_percentage DESC;

-- =========================================
-- STEP 6: REVENUE IMPACT QUERIES
-- =========================================

-- 1. Calculate average monthly revenue per customer
SELECT ROUND(AVG(monthly_charges), 2) AS avg_monthly_revenue
FROM customers;

-- 2. Estimate customer lifetime value (CLTV)
SELECT ROUND(AVG(monthly_charges) * AVG(tenure_months), 2) AS avg_cltv
FROM customers;

-- 3. Revenue loss due to churn
SELECT ROUND(SUM(monthly_charges * tenure_months), 2) AS total_revenue_lose
FROM customers
WHERE churn_label = 'Yes';

-- 4. Potential revenue retention if churn is reduced by 10%
SELECT ROUND(SUM(monthly_charges * tenure_months) * 0.10, 2) AS revenue_saved_if_churn_reduced_10_percent
FROM customers
WHERE churn_label = 'Yes'; 

-- =========================================
-- STEP 7: ADVANCED SQL ANALYSIS
-- Task: Utilize Subqueries and Ranking functions to uncover deeper insights
-- =========================================

-- 1. Rank churned customer by total revenue contributed before leaving 
SELECT 
	customer_id, 
    tenure_months, 
    monthly_charges, 
	(monthly_charges * tenure_months) AS total_revenue,
    RANK() OVER (ORDER BY (monthly_charges * tenure_months) DESC) AS revenue_rank
FROM customers
WHERE churn_label = 'Yes'
LIMIT 10;

-- 2. Find churn customers whose monthly charges are higher than average monthly charges of all customers
SELECT customer_id, monthly_charges, churn_label
FROM customers
WHERE churn_label = 'Yes' 
	AND monthly_charges > (SELECT AVG(monthly_charges) AS total_average FROM customers);

-- 3. Track cumulative number of churned customers month by month
SELECT tenure_months,
       SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) 
           OVER (ORDER BY tenure_months ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_churn,
       COUNT(*) 
           OVER (ORDER BY tenure_months ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_customers
FROM customers
ORDER BY tenure_months;
