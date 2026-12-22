# Retail Sales & Customer Insights (SQL)

A relational SQL analysis project built in **SQL Server Management Studio (SSMS)** to uncover revenue drivers, top-spending customers, and monthly sales trends.

## Project Files
- `database_setup.sql` — Creates the `RetailSQLProject` database, `Customers` and `Orders` tables with Primary/Foreign Key constraints, and inserts sample transactional data.
- `retail_sales_analysis.sql` — Contains business analysis queries using `INNER JOIN`, `GROUP BY`, `ORDER BY`, `TOP`, and date formatting.

## Key Business Insights
- **Top Customers:** Sneha Patel (₹83,000) and Aarav Sharma (₹67,000) lead total spending, highlighting strong **Corporate** segment demand.
- **Category Leader:** **Technology** drives the majority of revenue (₹2,02,000 across 6 orders, ₹31,000 profit).
- **Monthly Trend:** Sales dipped slightly from January (₹81,000) to February (₹71,500) before surging to a Q1 peak of **₹1,05,000 in March**.

## Tools & SQL Concepts Used
- **Tool:** Microsoft SQL Server / SSMS
- **Concepts:** DDL/DML, Primary & Foreign Keys, `INNER JOIN`, `GROUP BY`, `ORDER BY`, Aggregations (`SUM`, `COUNT`, `ROUND`), `TOP N` analysis, and `FORMAT()` date functions.
