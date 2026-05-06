# Telco Customer Churn Analysis

**Author:** Rakshith Chandupatla  
**Role Target:** Entry-Level Data Analyst  
**Tools:** Python, pandas, SQL, SQLite, matplotlib, seaborn, HTML dashboard preview  
**Dataset:** IBM Telco Customer Churn dataset with 7,043 customers

## Business Problem

A telecom company wants to reduce customer churn by identifying which customer groups are most likely to leave and which business actions could improve retention. This project analyzes churn patterns across contract type, tenure, monthly charges, internet service, payment method, and support services.

## Project Structure

```text
Customer-Churn-Analysis/
├── data/
│   ├── telco_churn_raw.csv
│   ├── telco_churn_clean.csv
│   └── telco_churn.db
├── notebooks/
│   └── churn_analysis.ipynb
├── sql/
│   └── analysis_queries.sql
├── dashboard/
│   ├── telco_churn_dashboard.html
│   ├── chart_churn_overview.png
│   ├── chart_contract_churn.png
│   ├── chart_tenure_churn.png
│   ├── chart_charge_churn.png
│   └── chart_service_churn.png
├── requirements.txt
└── README.md
```

## What I Built

- Cleaned customer churn data and converted `TotalCharges` into a numeric field.
- Engineered analysis fields including churn flag, senior citizen label, tenure group, monthly charge tier, internet service flags, fiber optic flag, and support service flag.
- Loaded the cleaned dataset into SQLite for SQL analysis.
- Wrote 10 SQL queries covering churn KPIs, contract risk, tenure risk, charge tiers, internet service, support services, payment method, customer profiles, revenue at risk, and window-function ranking.
- Built a static HTML dashboard preview using generated analysis charts.

## Key Findings

1. **Overall churn rate is 26.5%:** 1,869 of 7,043 customers churned.
2. **Contract type is the strongest signal:** Month-to-month customers churn at 42.7%, compared with 11.3% for one-year contracts and 2.8% for two-year contracts.
3. **Early tenure customers are highest risk:** Customers with 0-12 months tenure churn at 47.4%.
4. **High monthly charges increase risk:** Customers in the high charge tier churn at 35.4%.
5. **Fiber optic customers churn more:** Fiber optic customers churn at 41.9%, higher than DSL customers at 19.0%.
6. **Monthly revenue at risk is about $139,131:** This is the monthly charge value attached to customers who churned.

## Recommendations

- Offer annual contract incentives to month-to-month customers.
- Build a first-year onboarding and check-in program for customers in their first 12 months.
- Bundle online security or tech support for customers with internet service but no support add-ons.
- Review the value proposition for high monthly charge customers, especially fiber optic customers.
- Monitor electronic check customers as a high-risk payment segment.

## How to Run

Create and activate the virtual environment:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

Run the notebook:

```bash
jupyter notebook notebooks/churn_analysis.ipynb
```

Run the SQL analysis:

```bash
sqlite3 data/telco_churn.db < sql/analysis_queries.sql
```

Open the dashboard preview:

```bash
open dashboard/telco_churn_dashboard.html
```

## Interview Talking Points

- I framed churn as a business retention problem, not just a charting exercise.
- I used Python for cleaning and feature engineering, SQL for segment analysis, and visualizations for stakeholder communication.
- The SQL file includes `CASE` logic, grouped aggregations, a CTE, and a window function with `RANK()`.
- The strongest recommendation is to target month-to-month, early-tenure, high-charge customers with retention offers and support bundles.

## Data Source

IBM Telco Customer Churn sample dataset:  
https://raw.githubusercontent.com/IBM/telco-customer-churn-on-icp4d/master/data/Telco-Customer-Churn.csv
