# 📊 Bank Customer Churn Analysis

---

## 🔎 Overview

This project analyzes bank customer behavior to identify churn patterns, high-risk customer segments, and the key factors driving customer attrition.  

The analysis was performed using **SQL, Excel, and Power BI** to transform raw customer data into actionable business insights and an interactive dashboard.

---

## 🎯 Objectives

- Analyze overall customer churn and retention performance
- Identify high-risk customer segments
- Understand the impact of customer activity and product utilization
- Analyze customer contact frequency vs churn
- Detect retention improvement opportunities
- Build an interactive Power BI dashboard for business decision-making

---

## 🛠️ Tools & Technologies

- SQL (MySQL)
- Microsoft Excel
- Power BI

---

## 📂 Dataset

The dataset includes banking customer information such as:

- Customer ID
- Customer Activity Level
- Product Utilization Segment
- Customer Contact Frequency
- Churn Status
- Tenure Group
- Customer Retention Metrics

---

## 📊 Key Analysis

### 1. KPI Analysis

- Total Customers
- Churned Customers
- Churn Rate
- Retention Rate

---

### 📉 2. Activity Level Analysis

- Compared churn rates across Low, Medium, and High activity customers
- Identified low activity customers as the highest churn contributors

---

### 📌 3. Utilization Segment Analysis

- Analyzed churn distribution across utilization segments
- Identified low utilization customers as the major churn segment

---

### ⚠️ 4. Risk Segment Analysis

- Combined Activity Level and Utilization Segment
- Created risk combinations such as:
  - Low Activity + Low Utilization
  - Low Activity + High Utilization
  - Medium Activity + Low Utilization
- Identified the highest-risk customer groups

---

### 📞 5. Customer Contact Frequency Analysis

- Studied the relationship between customer support interactions and churn
- Observed churn increasing sharply with higher contact frequency

---

### 📈 6. Retention Analysis

- Compared churn vs retention performance
- Evaluated overall customer stability and retention opportunities

---

## 💡 Key Insights

- Low Activity customers show the highest churn rate at **31.53%**
- Nearly **78%** of churn comes from Low Utilization customers
- Low Activity + Low Utilization is the most at-risk customer segment
- Customers contacting the bank frequently have significantly higher churn
- Customers contacting the bank 6 times show **100% churn**
- Medium and High activity customers demonstrate stronger retention
- Overall retention remains strong at **83.93%**

---

## 🖥️ Dashboard
![Dashboard](dashboard/Bank_Churn_Dashboard.png)

---

## 📄 Report
Detailed project report available here:

📑 [View Report](report/Bank-Customer-Churn-Report.pdf)

---

## 🧾 SQL Analysis

Complete SQL queries used for analysis are available here:

📂 [View SQL Queries](sql/bank-churners-queries.sql)

---

## 🚀 How to Use

1. Download the dataset from the `dataset` folder
2. Run SQL queries from the `sql` folder
3. Open the Power BI dashboard from the `dashboard` folder
4. Explore churn trends and customer risk insights

---

## 📌 Conclusion

This project demonstrates how customer engagement, utilization behavior, and service interaction patterns influence customer churn.  

The dashboard helps businesses identify high-risk customers early and supports proactive retention strategies using data-driven insights.

---

## 🔗 Author
**Aditya Pal**

LinkedIn: www.linkedin.com/in/aditya-pal-a5523b27b

GitHub: https://github.com/adityapal-007
