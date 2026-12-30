USE telco_churn;

-- Q1: Overall business snapshot

SELECT COUNT(*)                          AS total_customers,
       SUM(churn_flag)                   AS churned_customers,
       ROUND(AVG(churn_flag) * 100, 2)   AS churn_rate_pct,
       ROUND(SUM(MonthlyCharges), 2)     AS total_monthly_revenue,
       ROUND(SUM(CASE WHEN churn_flag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco_clean;

-- Q2: Churn by contract type

SELECT Contract,
	   COUNT(*) AS customers,
       SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct
FROM telco_clean
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Q3: Churn by tenure group

SELECT tenure_group,
	   COUNT(*) AS customers,
       SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct
FROM telco_clean
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- Q4: Churn by Internet Service

SELECT InternetService,
       COUNT(*) AS customers,
       SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct,
       ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge
FROM telco_clean
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- Q5: Churn by payment method

SELECT PaymentMethod,
       COUNT(*) AS customers,
       SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct
FROM telco_clean
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Q6: Do add-on services reduce churn?

SELECT 'OnlineSecurity' AS service, OnlineSecurity AS has_service,
       COUNT(*) AS customers, ROUND(AVG(churn_flag)*100, 2) AS churn_rate_pct
FROM telco_clean WHERE InternetService <> 'No' GROUP BY OnlineSecurity
UNION ALL
SELECT 'OnlineBackup', OnlineBackup, COUNT(*), ROUND(AVG(churn_flag)*100, 2)
FROM telco_clean WHERE InternetService <> 'No' GROUP BY OnlineBackup
UNION ALL
SELECT 'DeviceProtection', DeviceProtection, COUNT(*), ROUND(AVG(churn_flag)*100, 2)
FROM telco_clean WHERE InternetService <> 'No' GROUP BY DeviceProtection
UNION ALL
SELECT 'TechSupport', TechSupport, COUNT(*), ROUND(AVG(churn_flag)*100, 2)
FROM telco_clean WHERE InternetService <> 'No' GROUP BY TechSupport;

-- Q7: Demographics

SELECT 'SeniorCitizen' AS attribute, SeniorCitizen AS value,
       COUNT(*) AS customers, ROUND(AVG(churn_flag)*100, 2) AS churn_rate_pct
FROM telco_clean GROUP BY SeniorCitizen
UNION ALL
SELECT 'Partner', Partner, COUNT(*), ROUND(AVG(churn_flag)*100, 2)
FROM telco_clean GROUP BY Partner
UNION ALL
SELECT 'Dependents', Dependents, COUNT(*), ROUND(AVG(churn_flag)*100, 2)
FROM telco_clean GROUP BY Dependents
UNION ALL
SELECT 'Gender', gender, COUNT(*), ROUND(AVG(churn_flag)*100, 2)
FROM telco_clean GROUP BY gender;

-- Q8: Do churners pay more?

SELECT Churn,
       COUNT(*) AS customers,
       ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
       ROUND(AVG(tenure), 1) AS avg_tenure_months,
       ROUND(AVG(TotalCharges), 2) AS avg_total_charges
FROM telco_clean
GROUP BY Churn;

-- Q9: Combining two factors

SELECT Contract, InternetService,
       COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct
FROM telco_clean
GROUP BY Contract, InternetService
ORDER BY churn_rate_pct DESC;

-- Q10: Profile the highest-risk segment

SELECT COUNT(*) AS customers,
       SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct,
       ROUND(SUM(CASE WHEN churn_flag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco_clean
WHERE Contract = 'Month-to-month'
  AND InternetService = 'Fiber optic'
  AND PaymentMethod = 'Electronic check';
  
-- Query 11: does price still matter once we hold the service type constant?

  SELECT InternetService,
       CASE WHEN MonthlyCharges < 35 THEN '1. Low (<35)'
            WHEN MonthlyCharges < 70 THEN '2. Mid (35-70)'
            WHEN MonthlyCharges < 90 THEN '3. High (70-90)'
            ELSE '4. Very high (90+)' END AS price_band,
       COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct
FROM telco_clean
GROUP BY InternetService, price_band
ORDER BY InternetService, price_band;

-- Query 12: do add-ons still matter once we hold the contract type constant?

SELECT Contract, TechSupport,
       COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct
FROM telco_clean
WHERE InternetService <> 'No'
GROUP BY Contract, TechSupport
ORDER BY Contract, TechSupport;