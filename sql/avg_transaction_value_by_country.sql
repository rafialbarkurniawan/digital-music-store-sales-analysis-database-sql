SELECT
	BillingCountry,
	COUNT(InvoiceId) AS InvoiceCount,
	ROUND(AVG(Total), 2) AS AverageInvoiceValue
FROM Invoice
GROUP BY BillingCountry
ORDER BY AverageInvoiceValue DESC, InvoiceCount DESC;