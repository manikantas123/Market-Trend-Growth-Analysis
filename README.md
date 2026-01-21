# 📊 Market Trend & Growth Analysis using SQL & Power BI

## 📌 Project Overview
This project presents an **end-to-end Market Trend Analysis** using **SQL Server** for data processing and **Power BI** for visualization.  
The objective is to analyze **multi-year sales and market share data**, identify growth patterns, and present business-ready insights through an interactive dashboard.

The project focuses on **business KPIs** rather than just charts, making it suitable for academic evaluation, portfolio presentation, and interviews.

---

## 🎯 Business Objectives
- Analyze revenue trends across multiple years
- Measure year-over-year (YoY) growth
- Identify top-performing product categories and regions
- Compare market share among competing companies
- Provide an executive-level summary using KPIs

---

## 🛠️ Technologies Used
- **SQL Server 2022** – Data storage and analysis
- **SQL** – Data modeling, aggregation, and YoY calculations
- **Power BI Desktop** – Dashboard creation and visualization

---

## 🗂️ Data Model

### 1️⃣ Sales_Data Table
| Column Name | Description |
|------------|-------------|
| order_date | Date of sales transaction |
| product_category | Product category |
| region | Sales region |
| revenue | Revenue amount |

### 2️⃣ Market_Share Table
| Column Name | Description |
|------------|-------------|
| year | Year |
| company | Company name |
| market_share | Market share percentage |

---

## 📈 Dashboard Features
- 📉 **Revenue Trend (2021–2024)** – Year-wise revenue growth
- 🥧 **Market Share by Company** – Competitive comparison
- 📊 **Revenue by Product Category** – Product performance
- 🌍 **Revenue by Region** – Regional contribution
- 📌 **KPI Cards**
  - Total Revenue
  - YoY Revenue Growth (%)

---

## 🧮 Key Metric: YoY Revenue Growth
The Year-over-Year growth metric measures how revenue changes compared to the previous year and helps assess business performance momentum.

This metric was implemented using:
- SQL trend logic
- Power BI DAX measure

---

## 🖼️ Dashboard Preview
![Dashboard Screenshot](Screenshots/dashboard.png)

---

## ▶️ How to Run the Project
1. Open **SQL Server Management Studio**
2. Run the script in `SQL_Scripts.sql` to create tables and insert data
3. Open `PowerBI_Dashboard.pbix` in **Power BI Desktop**
4. Click **Refresh** to load data from SQL Server
5. Explore insights using the dashboard visuals

---

## ✅ Key Insights
- Revenue shows consistent growth across all years
- Electronics is the highest revenue-generating category
- The South region contributes the maximum revenue
- Alpha Corp leads market share consistently
- Overall YoY revenue growth is strong and positive

---

## 🏆 Outcome
This project demonstrates:
- End-to-end BI workflow (SQL → Power BI)
- Strong understanding of business KPIs
- Ability to translate raw data into actionable insights
- Professional dashboard design and documentation

---

⭐ *This project was created for learning, portfolio building, and interview demonstration purposes.*
