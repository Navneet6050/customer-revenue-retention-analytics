# Customer Revenue & Retention Analytics Engine

## 📌 Overview
This project demonstrates advanced SQL-based business analytics on an e-commerce dataset. 
It focuses on revenue analysis, customer retention, cohort performance, and revenue contribution insights.

---

## 🗄 Database Schema
The database follows a normalized relational structure:

- Customers
- Products
- Orders
- Order_Items

Primary and foreign key constraints ensure referential integrity.

---

## 📊 Key Analytics Performed

- Total & Monthly Revenue Analysis
- Repeat Customer Rate
- Customer Lifetime Value (CLV)
- RFM Metrics (Recency, Frequency, Monetary)
- Revenue Ranking using Window Functions
- Cohort Revenue Analysis
- Revenue Contribution Percentage

---

## 📈 Key Business Insights

- Total Revenue: ₹486,000
- Top Customer: Amit Sharma (40.74% revenue contribution)
- Repeat Customer Rate: 20%
- Highest Revenue Cohort: January 2023
- Revenue concentration among top 2 customers

---

## 🛠 Tech Stack

- MySQL
- Advanced SQL
- Window Functions
- Subqueries & Aggregations
- Relational Data Modeling

---

## 🚀 How To Run

1. Execute `schema.sql`
2. Execute `data_inserts.sql`
3. Execute `analytics_queries.sql`

---

## 📂 Project Structure

```
customer-revenue-retention-analytics/
│
├── schema.sql
├── data_inserts.sql
├── analytics_queries.sql
└── README.md
```

