# Telco Customer Churn Analysis (MySQL + Excel)

Analysis of 7,043 telecom customers to find who churns, when, and how much revenue it costs. Built with MySQL for cleaning and analysis, and Excel for pivot tables and a dashboard.

![Dashboard](images/dashboard.png)

## Business Problem
Customer churn is expensive. This project answers: which customers are most likely to leave, what do they have in common, and where should a retention team focus first?

## Dataset
IBM Telco Customer Churn sample dataset (Kaggle): 7,043 customers, 21 columns covering demographics, services, contract, billing and a churn label.
Source: [Kaggle – Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

## Tools
- **MySQL**: staging table, cleaning, analysis queries
- **Excel**: data dictionary, pivot tables, charts, dashboard

## Workflow
1. **Explore** the CSV in Excel and document each column in a data dictionary.
2. **Load** the raw file into a MySQL staging table (`telco_raw`) and verify row counts against Excel.
3. **Clean** into `telco_clean`: converted `TotalCharges` to a number (11 blank values belong to new customers with tenure 0 and were set to 0), standardised Yes/No columns, merged "No internet/phone service" into "No", and added `churn_flag` and `tenure_group`.
4. **Analyse** churn by contract, tenure, service type, payment method, add-ons and demographics with SQL.
5. **Visualise** the results with pivot tables and an Excel dashboard.

## Key Findings
- **Overall:** 26.54% of customers churned (1,869 of 7,043). They represent about 30.5% of monthly revenue (139,130.85 of 456,116.60).
- **Contract:** month-to-month customers churn at 42.71%, versus 11.27% (one-year) and 2.83% (two-year).
- **Tenure:** 47.44% of customers in their first 12 months churn; the rate falls to 9.51% beyond 48 months.
- **Internet service:** fiber optic customers churn at 41.89%, versus 18.96% for DSL.
- **Payment method:** electronic check users churn at 45.29%; the other methods range from 15.24% to 19.11%.
- **Add-ons:** among internet customers, those without TechSupport or OnlineSecurity churn at about 41.6% to 41.8%, roughly 2.7x the rate of those with TechSupport (15.17%). The pattern holds within each contract type.
- **Demographics:** seniors (41.68%) and customers without a partner or dependents churn more; gender makes almost no difference.
- **Highest-risk segment:** month-to-month + fiber optic + electronic check customers: 1,307 customers (18.6% of the base) with a 60.37% churn rate, accounting for about 42% of all churners and about 49% of lost monthly revenue.

## Recommendations
1. Offer incentives to move month-to-month customers onto 1 or 2-year contracts.
2. Build a first-year retention program (onboarding, early check-ins, early-life offers).
3. Target the highest-risk segment with a dedicated retention campaign.
4. Promote TechSupport and OnlineSecurity bundles, ideally as a pilot with a control group.
5. Review the electronic check payment experience and nudge users to automatic payment.
6. Investigate fiber optic service quality and competition before changing prices.

## Limitations
- The relationships found are **associations, not proof of cause** (for example, add-ons may reflect more engaged customers).
- The data is a single snapshot, so trends over time cannot be assessed.
- No predictive model was built; this is descriptive analysis.

## Repository Structure
- `sql/`: scripts run in numeric order (01 to 05)
- `excel/`: workbook with data dictionary, findings, pivots and dashboard
- `data/processed/`: cleaned dataset exported from MySQL
- `images/`: dashboard screenshot

## How to Reproduce
1. Download the dataset from Kaggle and load it into MySQL using `sql/01_create_tables.sql` and the Table Data Import Wizard.
2. Run `sql/02_verify_import.sql` to confirm 7,043 rows.
3. Run `sql/03_clean_data.sql`, then `sql/04_verify_clean.sql`.
4. Run `sql/05_analysis.sql`.

## Author
Harshil Patel – B.E. Computer Engineering, SVIT Vasad
[LinkedIn link] | [email]