USE telco_churn;

SELECT 'gender' AS col, gender AS val, COUNT(*) AS n FROM telco_raw GROUP BY gender
UNION ALL SELECT 'SeniorCitizen', SeniorCitizen, COUNT(*) FROM telco_raw GROUP BY SeniorCitizen
UNION ALL SELECT 'Partner', Partner, COUNT(*) FROM telco_raw GROUP BY Partner
UNION ALL SELECT 'Dependents', Dependents, COUNT(*) FROM telco_raw GROUP BY Dependents
UNION ALL SELECT 'PhoneService', PhoneService, COUNT(*) FROM telco_raw GROUP BY PhoneService
UNION ALL SELECT 'MultipleLines', MultipleLines, COUNT(*) FROM telco_raw GROUP BY MultipleLines
UNION ALL SELECT 'InternetService', InternetService, COUNT(*) FROM telco_raw GROUP BY InternetService
UNION ALL SELECT 'OnlineSecurity', OnlineSecurity, COUNT(*) FROM telco_raw GROUP BY OnlineSecurity
UNION ALL SELECT 'OnlineBackup', OnlineBackup, COUNT(*) FROM telco_raw GROUP BY OnlineBackup
UNION ALL SELECT 'DeviceProtection', DeviceProtection, COUNT(*) FROM telco_raw GROUP BY DeviceProtection
UNION ALL SELECT 'TechSupport', TechSupport, COUNT(*) FROM telco_raw GROUP BY TechSupport
UNION ALL SELECT 'StreamingTV', StreamingTV, COUNT(*) FROM telco_raw GROUP BY StreamingTV
UNION ALL SELECT 'StreamingMovies', StreamingMovies, COUNT(*) FROM telco_raw GROUP BY StreamingMovies
UNION ALL SELECT 'Contract', Contract, COUNT(*) FROM telco_raw GROUP BY Contract
UNION ALL SELECT 'PaperlessBilling', PaperlessBilling, COUNT(*) FROM telco_raw GROUP BY PaperlessBilling
UNION ALL SELECT 'PaymentMethod', PaymentMethod, COUNT(*) FROM telco_raw GROUP BY PaymentMethod
UNION ALL SELECT 'Churn', Churn, COUNT(*) FROM telco_raw GROUP BY Churn;


SELECT COUNT(*) AS rows_with_extra_spaces
FROM telco_raw
WHERE customerID <> TRIM(customerID)
   OR Contract <> TRIM(Contract)
   OR PaymentMethod <> TRIM(PaymentMethod);	