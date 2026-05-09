-- 1 DATASET VIEW 

SELECT *
FROM bank_churners;

-- 2 OVERALL CHURN (KPI's)

SELECT 
	COUNT(client_id) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) * 100 / COUNT(client_id), 2) AS churn_rate,
    ROUND((COUNT(client_id) - SUM(churn_flag)) * 100 / COUNT(client_id), 2) AS retention_rate
FROM bank_churners;

-- 3 CHURN BY ACTIVITY LEVEL

SELECT 
	activity_level,
    COUNT(client_id) AS total_customers,
    SUM(churn_flag) AS churned_customers,
	ROUND(SUM(churn_flag) * 100 / COUNT(client_id), 2) AS churn_rate
FROM bank_churners
GROUP BY activity_level
ORDER BY churn_rate DESC;
    
-- 4 CHURN BY UTILIZATION SEGMENT

SELECT
	utilization_segment,
    COUNT(client_id) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) * 100 / COUNT(client_id), 2) AS churn_rate
FROM bank_churners
GROUP BY utilization_segment
ORDER BY churn_rate DESC;

-- 5 TOP RISK SEGMENT

SELECT
	activity_level,
    utilization_segment,
    tenure_group,
    ROUND(SUM(churn_flag) * 100 / COUNT(client_id), 2) AS churn_rate,
    COUNT(client_id) AS customers
FROM bank_churners
GROUP BY activity_level, utilization_segment, tenure_group
HAVING COUNT(client_id) >= 50
ORDER BY churn_rate DESC
LIMIT 10;

-- 6 CHURN BY AGE GROUP

SELECT
	CASE
		WHEN customer_age < 30 THEN '18-29'
        WHEN customer_age BETWEEN 30 AND 45 THEN '30-45'
        WHEN customer_age BETWEEN 46 AND 60 THEN '46-60'
        ELSE '60+'
	END AS age_group,
    COUNT(client_id) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) * 100 / COUNT(client_id), 2) AS churn_rate
FROM bank_churners
GROUP BY age_group
ORDER BY churn_rate DESC;

-- 7 CHURN BY GENDER

SELECT
    gender,
    COUNT(client_id) AS total_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM bank_churners
GROUP BY gender
ORDER BY churn_rate DESC;

-- 8 CHURN BY TENURE GROUP

SELECT
    tenure_group,
    COUNT(client_id) AS total_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM bank_churners
GROUP BY tenure_group
ORDER BY churn_rate DESC;

-- 9 Inactivity Impact

SELECT
    inactive_months,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM bank_churners
WHERE inactive_months > 0
GROUP BY inactive_months
ORDER BY churn_rate DESC;

-- 10 CHURN BY EDUCATION LEVEL

SELECT
    education_level,
    COUNT(client_id) AS customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM bank_churners
GROUP BY education_level
ORDER BY churn_rate DESC;

-- 11 CHURN BY MARITAL STATUS

SELECT
    marital_status,
    COUNT(client_id) AS customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM bank_churners
GROUP BY marital_status
ORDER BY churn_rate DESC;

-- 12 HIGH VALUE CUSTOMERS

SELECT
    CASE
        WHEN credit_limit >= 15000 THEN 'High Value'
        WHEN credit_limit BETWEEN 5000 AND 14999 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment,
    COUNT(client_id) AS customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM bank_churners
GROUP BY customer_segment
ORDER BY churn_rate DESC;

-- 13 CONTACT BEHAVIOUR

SELECT
	contact_count,
    COUNT(client_id) AS customers,
    ROUND(SUM(churn_flag) * 100 / COUNT(client_id), 2) AS churn_rate
FROM bank_churners
GROUP BY contact_count
ORDER BY contact_count DESC;
    
    
