select * from Healthcare

SELECT COUNT(*) AS patients,
       COUNT(billing_amount) AS billed,
       ROUND(SUM(billing_amount), 2) AS total_billing
FROM Healthcare

-- Expect 50000 | 49904 | 1277832227.07

--Billing and stay by medical condition. This shows which conditions are most expensive and longest

SELECT medical_condition,
       COUNT(*) AS patients,
       ROUND(AVG(billing_amount), 2) AS avg_billing,
       ROUND(AVG(CAST(DATEDIFF(DAY, date_of_admission, discharge_date) AS FLOAT)), 1) AS avg_stay_days
FROM Healthcare
GROUP BY medical_condition
ORDER BY avg_billing DESC;


--Emergency versus elective costs. This tests whether emergency admissions cost more.

SELECT admission_type,
       COUNT(*) AS admissions,
       ROUND(AVG(billing_amount), 2) AS avg_billing,
       ROUND(AVG(CAST(DATEDIFF(DAY, date_of_admission, discharge_date) AS FLOAT)), 1) AS avg_stay_days
FROM Healthcare
GROUP BY admission_type;

--Abnormal test rate by age group. This shows whether abnormal results rise with age.

SELECT CASE WHEN age BETWEEN 18 AND 30 THEN '18-30'
            WHEN age BETWEEN 31 AND 45 THEN '31-45'
            WHEN age BETWEEN 46 AND 60 THEN '46-60'
            WHEN age BETWEEN 61 AND 75 THEN '61-75'
            ELSE '76+' END AS age_group,
       COUNT(*) AS patients,
       ROUND(100.0 * SUM(CASE WHEN test_results = 'Abnormal' THEN 1 ELSE 0 END) / COUNT(*), 2) AS abnormal_pct
FROM Healthcare
GROUP BY CASE WHEN age BETWEEN 18 AND 30 THEN '18-30'
              WHEN age BETWEEN 31 AND 45 THEN '31-45'
              WHEN age BETWEEN 46 AND 60 THEN '46-60'
              WHEN age BETWEEN 61 AND 75 THEN '61-75'
              ELSE '76+' END
ORDER BY age_group;

--Monthly admissions trend. Note that May 2024 is a partial month because the data ends on 7 May.

SELECT YEAR(date_of_admission) AS yr,
       MONTH(date_of_admission) AS mo,
       COUNT(*) AS admissions
FROM Healthcare
GROUP BY YEAR(date_of_admission), MONTH(date_of_admission)
ORDER BY yr, mo;

--Insurance providers and their share of billing. This uses a window function, so the share column is calculated in SQL.
SELECT insurance_provider,
       ROUND(SUM(billing_amount), 2) AS total_billing,
       ROUND(100.0 * SUM(billing_amount) / SUM(SUM(billing_amount)) OVER (), 2) AS pct_of_billing
FROM Healthcare
GROUP BY insurance_provider
ORDER BY total_billing DESC;


--Busiest doctors. This lists the top 10 by patient count, using the Doctor column.

SELECT TOP 10 doctor, COUNT(*) AS patients, ROUND(AVG(billing_amount), 2) AS avg_billing
FROM Healthcare
GROUP BY doctor
ORDER BY patients DESC;

--Medication by condition. This shows which medications are most common for each condition.

SELECT medical_condition, medication, COUNT(*) AS prescriptions
FROM Healthcare
GROUP BY medical_condition, medication
ORDER BY medical_condition, prescriptions DESC;
