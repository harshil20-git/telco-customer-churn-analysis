CREATE TABLE telco_clean (
    customerID        VARCHAR(20) PRIMARY KEY,
    gender            VARCHAR(10),
    SeniorCitizen     VARCHAR(3),
    Partner           VARCHAR(3),
    Dependents        VARCHAR(3),
    tenure            INT,
    tenure_group      VARCHAR(10),
    PhoneService      VARCHAR(3),
    MultipleLines     VARCHAR(3),
    InternetService   VARCHAR(20),
    OnlineSecurity    VARCHAR(3),
    OnlineBackup      VARCHAR(3),
    DeviceProtection  VARCHAR(3),
    TechSupport       VARCHAR(3),
    StreamingTV       VARCHAR(3),
    StreamingMovies   VARCHAR(3),
    Contract          VARCHAR(30),
    PaperlessBilling  VARCHAR(3),
    PaymentMethod     VARCHAR(40),
    MonthlyCharges    DECIMAL(8,2),
    TotalCharges      DECIMAL(10,2),
    Churn             VARCHAR(3),
    churn_flag        TINYINT
);	


INSERT INTO telco_clean
SELECT
    TRIM(customerID),
    TRIM(gender),
    CASE WHEN SeniorCitizen = 1 THEN 'Yes' ELSE 'No' END,
    TRIM(Partner),
    TRIM(Dependents),
    tenure,
    CASE
        WHEN tenure BETWEEN 0 AND 12  THEN '0-12'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48'
        ELSE '49-72'
    END,
    TRIM(PhoneService),
    CASE WHEN TRIM(MultipleLines)   = 'No phone service'    THEN 'No' ELSE TRIM(MultipleLines)   END,
    TRIM(InternetService),
    CASE WHEN TRIM(OnlineSecurity)  = 'No internet service' THEN 'No' ELSE TRIM(OnlineSecurity)  END,
    CASE WHEN TRIM(OnlineBackup)    = 'No internet service' THEN 'No' ELSE TRIM(OnlineBackup)    END,
    CASE WHEN TRIM(DeviceProtection)= 'No internet service' THEN 'No' ELSE TRIM(DeviceProtection)END,
    CASE WHEN TRIM(TechSupport)     = 'No internet service' THEN 'No' ELSE TRIM(TechSupport)     END,
    CASE WHEN TRIM(StreamingTV)     = 'No internet service' THEN 'No' ELSE TRIM(StreamingTV)     END,
    CASE WHEN TRIM(StreamingMovies) = 'No internet service' THEN 'No' ELSE TRIM(StreamingMovies) END,
    TRIM(Contract),
    TRIM(PaperlessBilling),
    TRIM(PaymentMethod),
    MonthlyCharges,
    COALESCE(CAST(NULLIF(TRIM(TotalCharges), '') AS DECIMAL(10,2)), 0),
    TRIM(Churn),
    CASE WHEN TRIM(Churn) = 'Yes' THEN 1 ELSE 0 END
FROM telco_raw;