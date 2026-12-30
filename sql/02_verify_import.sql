USE telco_churn;

-- 1. Total rows (Excel said 7043)
SELECT COUNT(*) AS total_rows FROM telco_raw;

-- 2. Churn split (Excel said 5174 No, 1869 Yes)
SELECT Churn, COUNT(*) AS customers
FROM telco_raw
GROUP BY Churn;

-- 3. Duplicate check (should equal total rows)
SELECT COUNT(DISTINCT customerID) AS unique_ids FROM telco_raw;

-- 4. The problem rows (Excel said 11)
SELECT COUNT(*) AS blank_total_charges
FROM telco_raw
WHERE TRIM(TotalCharges) = '' OR TotalCharges IS NULL;	