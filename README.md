 FMCG Edible Oil Market Analysis (2022–2024) 🛢️📊
An End-to-End T-SQL Analytics Project

 📄 Project Overview
This project delivers a comprehensive market analysis of the FMCG edible oil sector based on a dataset covering 2,000 sales transactions across 12 major cities and 8 key manufacturers over a 3-year timeframe (2022–2024).

The primary objective is to evaluate geographic distribution, market share trends, product class shifts, and pricing bracket dynamics to provide actionable business insights for supply chain and inventory management.

---

 🛠️ Tech Stack & Key SQL Techniques
Database Engine: Microsoft SQL Server (T-SQL)
Aggregation & Grouping: `GROUP BY`, `COUNT(DISTINCT)`, `COUNT(*)`
Window Functions:`SUM() OVER()` for market share percentages
Advanced Ranking:`RANK() OVER (PARTITION BY year ORDER BY...)` for yearly shift analysis
Data Formatting:`CAST(... AS DECIMAL(5,2))` for percentage precision

---

 📊 Key Findings & Insights
1. Data Completeness: 2,000 records checked across 36 consecutive months with zero temporal gaps.
2. Geographic Balance: Sales are evenly distributed across 12 cities (7.15% to 9.95%), led by Al Baha (9.95%) and Makkah (9.80%).
3.Product Ranking Shift:
  2022 Top Class: Vegetable Oil (147 transactions)
  2023 Top Class: Sunflower Oil (146 transactions)
  2024 Top Class: Corn Oil (144 transactions)
4. Manufacturer Performance: Highly competitive landscape among 8 major manufacturers, led by Al Hilal Industries (13.60% market share).

---

 📂 Repository Structure
 `SQL_Queries.sql` - Full T-SQL script containing all analysis phases.
 `FMCG Edible Oil Market Analysis.pdf` - Complete visual presentation and code documentation.
