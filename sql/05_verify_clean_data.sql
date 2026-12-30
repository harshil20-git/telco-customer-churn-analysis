-- 1. Row count (expect 7043)
SELECT COUNT(*) FROM telco_clean;

-- 2. Churn rate (expect about 26.54)
SELECT ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct FROM telco_clean;

-- 3. No leftover "No ... service" values (expect 0)
SELECT COUNT(*) FROM telco_clean
WHERE MultipleLines LIKE 'No %service' OR OnlineSecurity LIKE 'No %service'
   OR OnlineBackup LIKE 'No %service' OR DeviceProtection LIKE 'No %service'
   OR TechSupport LIKE 'No %service' OR StreamingTV LIKE 'No %service'
   OR StreamingMovies LIKE 'No %service';

-- 4. The 11 new customers now have TotalCharges = 0 (expect 11)
SELECT COUNT(*) FROM telco_clean WHERE tenure = 0 AND TotalCharges = 0;

-- 5. Any NULLs left in TotalCharges (expect 0)
SELECT COUNT(*) FROM telco_clean WHERE TotalCharges IS NULL;

-- 6. Tenure group distribution
SELECT tenure_group, COUNT(*) AS customers, ROUND(AVG(churn_flag)*100, 1) AS churn_pct
FROM telco_clean GROUP BY tenure_group ORDER BY MIN(tenure);