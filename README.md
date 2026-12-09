# Olist E-Commerce Operations & Customer Retention Analysis

## 📌 Business Problem
Despite strong top-line revenue growth (R$ 13.22M across 96,478 delivered orders), customer repeat purchase rate remains critically low at **3.00%**, while regional delivery bottlenecks impact customer experience. This project analyzes revenue drivers, customer segmentation, and fulfillment delays using **PostgreSQL** and **Google Sheets/Excel**.

## 🛠 Tech Stack & SQL Concepts Used
- **Database:** PostgreSQL (`Joins`, `CTEs`, `Window Functions - LAG, DENSE_RANK, SUM OVER`, `CASE WHEN`, `Date/Time Extraction`)
- **Visualization:** Executive 1-Page KPI Dashboard

## 📊 Key Findings & Actionable Recommendations
1. **Seller Fulfillment Bottleneck:** Orders dispatched late by sellers result in a **~24% late delivery rate** compared to **~6%** for on-time dispatches. *Recommendation: Enforce strict seller dispatch SLAs and automated penalty triggers.*
2. **Customer Retention Opportunity:** **97%** of buyers are one-time customers, yet **Mid-Tier (37.7%)** and **VIP (25.5%)** segments drive over **63%** of total revenue. *Recommendation: Launch targeted post-purchase loyalty coupons to convert one-time Mid-Tier buyers into repeat customers.*
3. **Regional Logistics Optimization:** States like **MA (~19.5%)**, **CE (~15%)**, and **BA (~14%)** experience the highest late delivery rates. *Recommendation: Partner with regional carriers or establish local fulfillment hubs in Northeast Brazil.*
