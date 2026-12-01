# Chinook Digital Music Store Sales Analysis

## 1. Project Overview
This project analyzes sales, customer purchasing behavior, genre performance, and regional transaction patterns from the **Chinook** sample SQLite database (`Chinook_Sqlite.sqlite`). Using structured SQL queries and quality assurance checks across 412 invoices and 2,240 line-item units spanning `2021-01` to `2025-12`, the analysis summarizes total revenue (`2,328.60`), monthly sales stability, top-performing genres and customers, and country-level invoice metrics.

---

## 2. Business Problem
Digital music storefronts rely on transaction, customer, catalog, and billing data to understand where revenue originates, how sales fluctuate over time, and how customer spending behaves across markets. This analysis addresses five core business questions:
- **Geographic Sales:** Which country generates the highest total invoice value?
- **Monthly Sales:** Are there periods with notable increases or decreases in monthly sales?
- **Genre Performance:** Which music or media genre generates the highest revenue and unit volume?
- **Customer Analysis:** Is sales revenue heavily concentrated among a small group of top customers?
- **Transaction Analysis:** How does the average transaction value differ across billing countries?

---

## 3. Dataset Source and MIT License
- **Official Repository:** Chinook Database — GitHub (`https://github.com/lerocha/chinook-database`)
- **SQLite File:** `Chinook_Sqlite.sqlite`
- **Database Documentation:** Chinook Database README (`https://github.com/lerocha/chinook-database/blob/master/README.md`)
- **License:** MIT License. You must include the original copyright notice and license permission notice when distributing copies or substantial portions of the database.

> **MIT License Notice (Chinook Database):**  
> Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Database"), to deal in the Database without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Database, and to permit persons to whom the Database is furnished to do so, subject to the following conditions: The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Database.

---

## 4. Tools Used
- **Database Engine & SQL Dialect:** SQLite (`Chinook_Sqlite.sqlite`)
- **Data Exploration & Reporting:** SQL aggregate/date queries (`strftime`, `SUM`, `AVG`, `COUNT`, `ROUND`, `JOIN`, `GROUP BY`, `ORDER BY`), result screenshots, plain-text report (`report.txt`), and Markdown documentation (`README.md`)

---

## 5. Tables Analyzed
- **`Invoice` (412 rows):** Stores invoice headers including `InvoiceId`, `CustomerId`, `InvoiceDate`, `BillingCountry`, and `Total`.
- **`InvoiceLine` (2,240 rows):** Stores individual line items per invoice (`InvoiceLineId`, `InvoiceId`, `TrackId`, `UnitPrice`, `Quantity`).
- **`Customer` (59 rows):** Stores customer profiles (`CustomerId`, `FirstName`, `LastName`, `Country`).
- **`Track` (3,503 rows):** Stores individual track metadata and foreign keys (`TrackId`, `GenreId`, `UnitPrice`).
- **`Genre` (25 rows):** Stores genre categories (`GenreId`, `Name`).

---

## 6. SQL Queries and Explanations

### A. Monthly Sales Analysis
```sql
SELECT
    strftime('%Y-%m', InvoiceDate) AS YearMonth,
    ROUND(SUM(Total), 2) AS MonthlySales
FROM Invoice
GROUP BY YearMonth
ORDER BY YearMonth ASC;
```
- **Explanation:** Extracts the year and month (`YYYY-MM`) from `InvoiceDate`, aggregates `Invoice.Total` per month rounded to two decimal places, and orders the 60 monthly records chronologically.

### B. Top 10 Customers by Purchase Value
```sql
SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    COUNT(i.InvoiceId) AS TransactionCount,
    ROUND(SUM(i.Total), 2) AS TotalPurchaseValue
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId, CustomerName
ORDER BY TotalPurchaseValue DESC
LIMIT 10;
```
- **Explanation:** Joins `Customer` and `Invoice` on `CustomerId`, concatenates full names while grouping by `CustomerId` to avoid merging distinct customers with identical names, counts invoices per customer, sums purchase value, and returns the top 10 spenders.

### C. Genres by Total Units Sold
```sql
SELECT
    g.Name AS Genre,
    SUM(il.Quantity) AS UnitsSold
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.GenreId, g.Name
ORDER BY UnitsSold DESC;
```
- **Explanation:** Joins `InvoiceLine`, `Track`, and `Genre` along primary/foreign keys and sums `InvoiceLine.Quantity` by genre to rank categories from highest to lowest unit volume.

### D. Average Transaction Value by Country
```sql
SELECT
    BillingCountry,
    COUNT(InvoiceId) AS InvoiceCount,
    ROUND(AVG(Total), 2) AS AverageInvoiceValue
FROM Invoice
GROUP BY BillingCountry
ORDER BY AverageInvoiceValue DESC, InvoiceCount DESC;
```
- **Explanation:** Groups `Invoice` records by `BillingCountry` to compute total invoice count and average invoice value (`AVG(Total)`), ordered by highest average transaction size and invoice volume.

### E. Total Invoices and Country Revenue Summary
```sql
SELECT COUNT(*) AS Total_Invoices
FROM Invoice;

SELECT
    BillingCountry,
    COUNT(*) AS Total_Invoices,
    SUM(Total) AS Total_Revenue,
    AVG(Total) AS Average_Invoice
FROM Invoice
GROUP BY BillingCountry
ORDER BY Total_Revenue DESC;
```
- **Explanation:** Verifies the total invoice count (`412`) and compares each billing country's invoice volume, total revenue, and unrounded/exact average invoice value.

---

## 7. Query Result Screenshots
The following screenshots from SQLite query executions are included in this project:
- `month_revenue_analysis.png` — Monthly sales (`YearMonth`, `MonthlySales`, 60 rows returned)
- `top_10_member_by_invoice.png` — Top customers ranked by `TotalPurchaseValue` and `TransactionCount` (10 rows returned)
- `genre_by_total_unit_sales.png` — Genres ranked by `UnitsSold` (24 active genres returned)
- `average_transaction_value_by_country.png` — Country breakdown showing `BillingCountry`, `InvoiceCount`, and `AverageInvoiceValue` (24 rows returned)
- `total_invoices.png` — Total invoice count verification (`412` rows in `Invoice`)
- `total_invoices_by_country.png` — Country-level breakdown of `Total_Invoices`, `Total_Revenue`, and `Average_Invoice` (24 rows returned)
- `look_member_list.png`, `member_filter_by_country.png`, `sort_data.png`, `first_five_member.png` — Supporting customer table inspection and filtering checks (`59` total customers)

---

## 8. Validated Insights
- **Geographic Sales:** The **USA** generates the highest total invoice value at **523.06** across **91 invoices** (**22.46%** of total revenue `2,328.60`), ahead of **Canada** (**303.96**, `56` invoices), **France** (**195.10**, `35` invoices), and **Brazil** (**190.10**, `35` invoices).
- **Monthly Sales:** Monthly revenue averages **38.81** (median **37.62**) across 60 months (`2021-01` to `2025-12`), with **43 of 60 months** at **37.62**. Peaks occur in **January 2022 (52.62)**, **April 2023 (51.62)**, and **June 2023 (50.62)**, while the lowest month is **November 2023 (23.76)**, followed by **February 2025 (27.72)**.
- **Genre Performance:** **Rock** leads in both units sold (**835 units**, **37.28%** of `2,240` units) and revenue (**826.65**, **35.50%** of `2,328.60` total revenue), followed by **Latin** (**386 units** / **382.14**), **Metal** (**264 units** / **261.36**), and **Alternative & Punk** (**244 units** / **241.56**).
- **Customer Analysis:** Sales are fairly evenly spread across the **59 customers** (lifetime spend between **36.64** and **49.62**; mean **39.47**, median **37.62**). The top 10 customers—led by **Helena Holý (49.62)**, **Richard Cunningham (47.62)**, and **Luis Rojas (46.62)**—account for **451.20** or **19.38%** of total revenue, indicating low extreme concentration.
- **Transaction Analysis:** Across 412 invoices and 24 countries, the overall average invoice value is **5.65**, with country averages ranging from **5.37** to **6.66**. **Chile** has the highest average invoice value (**6.66** across `7` invoices), followed by **Hungary** (**6.52**) and **Ireland** (**6.52**), whereas high-volume markets like the **USA** (**5.75** across `91` invoices) and **Canada** (**5.43** across `56` invoices) sit closer to the overall average.

---

## 9. Limitations of Analysis
- **Simulated Dataset:** Sales figures come from a simulated sample database and do not represent real-world commercial transactions.
- **Store Scope:** The data reflects only a sample digital music store (`Chinook_Sqlite.sqlite`).
- **Currency Units:** Numeric currency figures are reported in the sample database's native units without converting to Indonesian Rupiah (IDR) or any other currency without an explicit exchange rate and context.
- **No Industry Generalization:** Findings cannot be used to generalize broader music industry trends or actual consumer behavior.