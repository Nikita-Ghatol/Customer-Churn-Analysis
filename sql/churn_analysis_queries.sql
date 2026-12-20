-- Customer Churn Analysis – MySQL 8+
-- Import the source CSV into a table named telco_churn before running.
-- Expected columns include customerID, Contract, tenure, PaymentMethod,
-- InternetService, MonthlyCharges, TotalCharges, Churn.

-- 1. Overall churn KPIs
SELECT
    COUNT(DISTINCT customerID) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
          / COUNT(DISTINCT customerID), 2) AS churn_rate_pct
FROM telco_churn;

-- 2. Churn by contract type
SELECT Contract,
       COUNT(*) AS customers,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       ROUND(100.0 * AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 3. Churn by tenure band
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,
    COUNT(*) AS customers,
    ROUND(100.0 * AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- 4. Churn by payment method
SELECT PaymentMethod,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- 5. Churn by internet service
SELECT InternetService,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- 6. Average monthly charges by churn status
SELECT Churn,
       COUNT(*) AS customers,
       ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
       ROUND(AVG(tenure), 1) AS avg_tenure_months
FROM telco_churn
GROUP BY Churn;

-- 7. High-value churned customers (top 10 by monthly charge)
SELECT customerID, Contract, tenure, MonthlyCharges, PaymentMethod
FROM telco_churn
WHERE Churn = 'Yes'
ORDER BY MonthlyCharges DESC
LIMIT 10;

-- 8. Churn by senior-citizen status
SELECT SeniorCitizen,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY SeniorCitizen;
