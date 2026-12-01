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