## telco-customer-churn-sql-analysis
The project analyzes the **Telco Customer Churn: IBM Dataset** using SQL.
The analysis focuses on customer behaviour, churn patterns, segmentation, and revenue impact.
The goal is to demostrate my **SQL querying, business analysis, and data storytelling skills** through structured steps. 

# Tools & Setup
**Database**: MySQL

**Dataset**: Telco Customer Churn: IBM Dataset

**Table**: customers

# Data Cleaning Steps
Before importing, the data was cleaned in MS Excel.
1. Cleaned column names (no spaces, lowercases).
2. The churn_reason column contains blanks after row 1870, left as is (customers who didn't churn have no reason).
3. Renamed the columns streaming_tv to tv and streaming_movies to movies.
4. Removed 11 rows from total_charges where tenure_months is zero (new customers with no billing data).
5. Skipped importing lat_long column as seperate latitude and longitude columns already exit.
6. Saved the cleaned data as CSV.

# Project Workflow
**Project title**: Telco Customer Churn Analytics

**SQL File**: telco_churn_analytics

The SQL analysis was conducted in 7 structured steps.

# Step 1: Basic Data Overview
Preview dataset, check table structure, count rows, and explore unique categorical values.

# Step 2: Data Quality Checks
Checked for duplicates, missing values, and nulls in the important columns.

# Step 3: Data Overview Queries
Churn distribution and numeric ranges. 

# Step 4: Descriptive Analytics
Churn patterns based by demographics, services, and account information.

# Step 5: Segmentation Analysis
Segmentation by payment method, senior citizens, and dependents.

# Step 6: Revenue Impact Queries
Total revenue, average, and CLTV analysis.

# Step 7: 
Subqueries, ranking, and cumulative churn analysis. 

