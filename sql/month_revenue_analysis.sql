SELECT
	strftime('%Y-%m', InvoiceDate) AS YearMonth,
	ROUND(SUM(Total), 2) AS MonthlySales
FROM Invoice
GROUP BY YearMonth
ORDER BY YearMonth ASC;