-- ============================================================
-- Telco Customer Churn Analysis - SQL Queries
-- Author  : Rakshith Chandupatla
-- Database: SQLite (telco_churn.db)
-- Table   : telco_churn
-- ============================================================

-- QUERY 1: Overall churn KPI summary
SELECT COUNT(*) AS Total_Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct, ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charge, ROUND(SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS Monthly_Revenue_At_Risk FROM telco_churn;

-- QUERY 2: Churn by contract type
SELECT Contract, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct, ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charge FROM telco_churn GROUP BY Contract ORDER BY Churn_Rate_Pct DESC;

-- QUERY 3: Churn by tenure group
SELECT TenureGroup, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct FROM telco_churn GROUP BY TenureGroup ORDER BY MIN(tenure);

-- QUERY 4: Churn by monthly charge tier
SELECT MonthlyChargeTier, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct, ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charge FROM telco_churn GROUP BY MonthlyChargeTier ORDER BY Avg_Monthly_Charge;

-- QUERY 5: Internet service churn comparison
SELECT InternetService, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct, ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charge FROM telco_churn GROUP BY InternetService ORDER BY Churn_Rate_Pct DESC;

-- QUERY 6: Support service impact
SELECT CASE WHEN HasSupportServices = 1 THEN 'Has online security or tech support' ELSE 'No online security or tech support' END AS Support_Status, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct FROM telco_churn WHERE InternetService <> 'No' GROUP BY HasSupportServices ORDER BY Churn_Rate_Pct DESC;

-- QUERY 7: Payment method risk
SELECT PaymentMethod, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct, ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charge FROM telco_churn GROUP BY PaymentMethod ORDER BY Churn_Rate_Pct DESC;

-- QUERY 8: Highest-risk customer profiles
SELECT Contract, InternetService, MonthlyChargeTier, TenureGroup, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct FROM telco_churn GROUP BY Contract, InternetService, MonthlyChargeTier, TenureGroup HAVING COUNT(*) >= 50 ORDER BY Churn_Rate_Pct DESC LIMIT 15;

-- QUERY 9: Revenue at risk by segment
SELECT Contract, COUNT(*) AS Customers, SUM(ChurnFlag) AS Churned_Customers, ROUND(SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS Monthly_Revenue_At_Risk, ROUND(SUM(CASE WHEN ChurnFlag = 1 THEN TotalCharges ELSE 0 END), 2) AS Historical_Revenue_Lost FROM telco_churn GROUP BY Contract ORDER BY Monthly_Revenue_At_Risk DESC;

-- QUERY 10: Window function ranking of churn risk by contract and internet service
WITH segment_churn AS (SELECT Contract, InternetService, COUNT(*) AS Customers, ROUND(AVG(ChurnFlag) * 100, 2) AS Churn_Rate_Pct FROM telco_churn GROUP BY Contract, InternetService) SELECT Contract, InternetService, Customers, Churn_Rate_Pct, RANK() OVER (ORDER BY Churn_Rate_Pct DESC) AS Churn_Risk_Rank FROM segment_churn ORDER BY Churn_Risk_Rank;
