SELECT
    BillingCountry,
    COUNT(*) AS Total_Invoices,
    SUM(Total) AS Total_Revenue,
    AVG(Total) AS Average_Invoice
FROM Invoice
GROUP BY BillingCountry
ORDER BY Total_Revenue DESC;