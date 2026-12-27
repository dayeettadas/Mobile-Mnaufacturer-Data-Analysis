# 📱 Mobile Manufacturer Data Analysis | Advanced SQL

![SQL](https://img.shields.io/badge/SQL-Advanced-4479A1?style=for-the-badge&logo=databricks&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Data Analytics](https://img.shields.io/badge/Data_Analytics-0078D4?style=for-the-badge)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

---

## 📌 Project Overview

This project focuses on analysing mobile phone sales and customer transactions using **Advanced SQL**.

The case study is based on a relational database called **Cellphones Information**, which contains information about mobile manufacturers, models, customers, locations and sales transactions.

The objective is to answer business-related questions using SQL queries and generate meaningful insights into sales performance, customer spending, product popularity and manufacturer performance.

---

## 🎯 Project Objectives

- Analyse mobile phone sales across different geographic locations.
- Identify leading mobile manufacturers and models.
- Evaluate product pricing and sales quantities.
- Understand customer purchasing and spending behaviour.
- Compare manufacturer performance across different years.
- Identify consistently high-performing mobile models.
- Analyse year-over-year changes in customer spending.

---

## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
| :--- | :--- |
| SQL | Data extraction and analysis |
| Microsoft SQL Server | Relational database management |
| SQL Server Management Studio (SSMS) | Database creation and query execution |
| Git & GitHub | Version control and project hosting |

---

## 🗄️ Database Schema

The database follows a **snowflake-style schema**, consisting of a central transaction table connected to multiple dimension tables.

| Table Name | Description |
| :--- | :--- |
| `DIM_MANUFACTURER` | Mobile manufacturer details |
| `DIM_MODEL` | Mobile model names, prices and manufacturer IDs |
| `DIM_CUSTOMER` | Customer information |
| `DIM_LOCATION` | Country, state, city and ZIP code information |
| `DIM_DATE` | Date, year, quarter and month information |
| `FACT_TRANSACTIONS` | Sales transactions, quantities and total prices |

### 🔗 Database Relationships

```mermaid
erDiagram
    DIM_MANUFACTURER ||--o{ DIM_MODEL : manufactures
    DIM_MODEL ||--o{ FACT_TRANSACTIONS : sold_in
    DIM_CUSTOMER ||--o{ FACT_TRANSACTIONS : purchases
    DIM_LOCATION ||--o{ FACT_TRANSACTIONS : occurs_at
    DIM_DATE ||--o{ FACT_TRANSACTIONS : recorded_on
```

The central fact table stores transaction-level information, while the dimension tables provide descriptive information for business analysis.

---

## 📂 Data Availability

The original case study assumes that the actual transaction data is unavailable.

Therefore, the database schema is based on the provided Entity Relationship Diagram (ERD), with SQL queries designed to answer the given business questions.

---

## 📊 Business Questions & Analysis

The project covers **10 advanced SQL business problems**.

| No. | Business Question | Analysis Purpose |
| :---: | :--- | :--- |
| 01 | Identify states with cellphone purchases from 2005 onwards | Geographic sales coverage |
| 02 | Identify the US state with the highest Samsung sales quantity | Regional brand performance |
| 03 | Calculate transaction counts by model, ZIP code and state | Product and location analysis |
| 04 | Identify the cheapest cellphone and its price | Product pricing analysis |
| 05 | Calculate average model prices for the top 5 manufacturers by sales quantity | Manufacturer and pricing analysis |
| 06 | Identify customers whose average spending exceeded 500 in 2009 | High-value customer identification |
| 07 | Identify models consistently ranked in the top 5 by quantity during 2008, 2009 and 2010 | Product performance consistency |
| 08 | Identify the second-highest-selling manufacturer in 2009 and 2010 | Manufacturer performance comparison |
| 09 | Identify manufacturers with sales in 2010 but not in 2009 | Year-over-year manufacturer activity |
| 10 | Analyse the top 100 customers, their yearly average spending, average quantity and percentage change in spending | Customer spending and growth analysis |

---

## 🧠 SQL Concepts Covered

### 🔹 Database Fundamentals

- Database and table creation
- Primary and foreign keys
- Relational database design
- Fact and dimension tables

### 🔹 Data Retrieval & Filtering

- SELECT statements
- WHERE conditions
- DISTINCT
- ORDER BY
- GROUP BY
- HAVING

### 🔹 Data Aggregation

- SUM()
- AVG()
- COUNT()
- MIN()
- MAX()

### 🔹 Advanced SQL Techniques

Suitable techniques for solving the case study include:

- INNER JOIN and LEFT JOIN
- Subqueries and nested queries
- Common Table Expressions (CTEs)
- Window functions
- RANK() and DENSE_RANK()
- ROW_NUMBER()
- LAG()
- PARTITION BY
- Set operations
- Year-over-year percentage calculations
- Top N analysis

---

## 📈 Key Analytical Areas

### 🌍 Geographic Sales Analysis

Identifies states and ZIP codes with mobile phone transactions and evaluates regional demand for specific manufacturers.

### 🏭 Manufacturer Performance

Compares manufacturers based on sales quantity, rankings and performance across different years.

### 📱 Product Performance

Identifies affordable mobile phones, popular models and products with consistently high sales quantities.

### 💰 Pricing Analysis

Evaluates mobile phone prices and compares average model prices across leading manufacturers.

### 👥 Customer Behaviour

Identifies high-value customers and analyses average spending and purchase quantities across different years.

### 📅 Year-over-Year Analysis

Evaluates changes in customer spending and manufacturer sales activity over time.

---

## 🧮 Key Business Metrics

| Metric | Description |
| :--- | :--- |
| Total Sales | Total recorded transaction value |
| Sales Quantity | Total number of mobile phones sold |
| Transaction Count | Number of sales transactions |
| Average Model Price | Average price associated with a mobile model |
| Average Customer Spend | Average transaction amount per customer |
| Average Purchase Quantity | Average number of units purchased |
| Manufacturer Rank | Manufacturer position based on sales performance |
| YoY Spending Change | Percentage change in customer spending compared with the previous year |

### Year-over-Year Growth Formula

```
YoY Growth (%) =
((Current Year Spend - Previous Year Spend)
 / Previous Year Spend) × 100
```

---

## 💡 Business Value

This analysis can support different business stakeholders:

| Stakeholder | Business Value |
| :--- | :--- |
| Sales Managers | Identify high-performing products and regions |
| Marketing Teams | Identify customer segments and regional brand demand |
| Product Managers | Evaluate product popularity and pricing |
| Business Managers | Compare manufacturer performance |
| Customer Relationship Teams | Identify high-value customers |
| Data Analysts | Generate business insights using advanced SQL |

---

## ✨ Project Highlights

- 10 business-oriented SQL problems
- Relational database schema design
- Multi-table data analysis
- Manufacturer and product ranking
- Customer segmentation based on spending
- Geographic sales analysis
- Historical sales comparison
- Year-over-year spending analysis
- Advanced SQL problem-solving

---

## 📁 Suggested Repository Structure

```
Mobile-Manufacturer-Data-Analysis/
│
├── Database_Creation.sql
├── SQL_Solutions.sql
└── README.md
```

---

## 🚀 How to Run the Project

1. Clone or download the repository.
2. Open Microsoft SQL Server Management Studio (SSMS).
3. Connect to a SQL Server instance.
4. Execute the database creation script.
5. Populate the database with authorized sample data, if available.
6. Open the SQL solutions file.
7. Execute the queries individually to analyse the results.

---

## ⚠️ Limitations & Future Scope

### Current Limitations

- The original transaction dataset is not available in the case study.
- Actual business findings depend on the data populated in the database.
- Product costs and profit margins are not included in the schema.

### Future Improvements

- Develop an interactive Power BI dashboard.
- Perform customer segmentation using RFM analysis.
- Analyse manufacturer profitability.
- Identify customer retention and purchasing patterns.
- Develop automated SQL reports.
- Perform sales forecasting using historical transaction data.

---

## 🎓 Skills Demonstrated

- Advanced SQL
- Relational Database Design
- Data Aggregation
- Analytical Problem-Solving
- Business Intelligence
- Customer Analysis
- Sales Analysis
- Data Interpretation

---

## 🏁 Conclusion

This project demonstrates how advanced SQL techniques can be applied to solve real-world business problems in the mobile phone industry.

The case study covers database design, sales analysis, manufacturer performance, customer behaviour and historical spending trends, highlighting the importance of SQL in business analytics.

---

## 📚 Acknowledgement

This project is based on an Advanced SQL Case Study provided by AnalytixLabs for educational purposes.

---

## 👩‍💻 Author

**Dayeetta Das**

[![GitHub](https://img.shields.io/badge/GitHub-dayeettadas-181717?style=for-the-badge&logo=github)](https://github.com/dayeettadas)

---

⭐ If you find this project useful, consider giving the repository a star!
