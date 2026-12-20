# Logistics-Delivery-Performance-Dashboard-
# 🚚 Logistics MIS – Data Analysis & KPI Dashboard

## 📌 Project Overview

The **Logistics MIS KPI Dashboard** project focuses on analysing logistics and delivery operations using MySQL and Microsoft Excel. The objective is to monitor delivery performance, identify shipment delays, evaluate executive efficiency, and track transportation costs through meaningful business KPIs.

The project involves extracting, joining, analysing, and transforming data from multiple relational tables to generate actionable business insights and build an interactive KPI dashboard.

## 🎯 Project Objectives

- Analyse order and shipment performance.
- Calculate overall delivery success rate.
- Identify delayed shipments and delivery issues.
- Evaluate delivery executive performance.
- Monitor transportation costs.
- Build an Excel KPI dashboard for business reporting.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data extraction, joins, filtering and analysis |
| Microsoft Excel | Data transformation, PivotTables and dashboard |
| Power Query | Data cleaning and merging tables |
| SQL | KPI calculations and business analysis |

## 🗂️ Database Structure

The project uses six relational tables:

| Table Name | Description |
|---|---|
| `city_master` | City information |
| `delivery_executives` | Delivery executive details |
| `orders` | Customer order information |
| `shipments` | Shipment and delivery status |
| `delivery_assignments` | Executive-to-shipment assignments |
| `transportation_cost` | Fuel and other transportation expenses |

**Dataset:** 1,000 orders and 1,000 shipment records, along with related assignment and transportation cost records.

## 📊 Key Performance Indicators (KPIs)

The dashboard tracks the following business metrics:

1. **Total Orders** – Total number of customer orders.
2. **Total Shipments** – Total number of shipments processed.
3. **Delivered Rate (%)** – Percentage of shipments successfully delivered.
4. **Delayed Shipment Count** – Number of shipments marked as delayed.
5. **Transportation Cost per Shipment** – Average transportation cost per shipment.
6. **Executive Delivery Rate (%)** – Delivery success rate of assigned shipments.

## 📈 Dashboard Preview

The Excel dashboard provides a consolidated view of logistics operations through KPI cards, charts, and summary reports.

**Dashboard Features:**
- Overall logistics performance monitoring.
- Delivery status analysis.
- City-wise delivery performance.
- Transportation cost tracking.
- Delivery executive performance analysis.

## 💻 SQL Analysis Performed

The project uses MySQL queries to perform:

- Multi-table JOIN operations.
- INNER JOIN and LEFT JOIN.
- Date-based analysis.
- Delivery delay calculations.
- Aggregate functions such as SUM(), COUNT(), and AVG().
- GROUP BY and ORDER BY.
- CASE statements for conditional analysis.
- KPI calculations.
- City-wise and executive-wise performance analysis.

## 🔍 Business Insights

The analysis helps answer important business questions:

- What is the overall delivery success rate?
- Which cities have better delivery performance?
- How many shipments are delayed?
- Which delivery executives have higher delivery rates?
- What is the average transportation cost per shipment?
- How can logistics operations be monitored more effectively?

## 📁 Project Structure

```text
Logistics-MIS-Project/
│
├── SQL/
│   ├── logistics_analysis.sql
│
├── Excel/
│   ├── Logistics_MIS_Dashboard.xlsx
│
├── Dataset/
│   └── Logistics_Data/
│
└── README.md
```

## 🚀 Key Learnings

- Working with relational databases and foreign keys.
- Writing SQL queries for business analysis.
- Combining multiple tables using JOIN operations.
- Calculating logistics and delivery KPIs.
- Cleaning and transforming data using Power Query.
- Creating KPI dashboards using Excel.
- Converting raw operational data into meaningful business insights.

## 👨‍💻 Author

**Prajwal Patil**

Data Analyst | SQL | Excel | Power BI | Python

- LinkedIn: [Connect with me](https://www.linkedin.com/in/prajwalpatil17/)
- GitHub: [Prajwalpatil17](https://github.com/Prajwalpatil17)

---

⭐ If you find this project useful, feel free to explore the repository!
