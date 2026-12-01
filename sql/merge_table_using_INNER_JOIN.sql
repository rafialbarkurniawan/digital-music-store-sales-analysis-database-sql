SELECT
	Invoice.InvoiceId,
	Invoice.InvoiceDate,
	InvoiceLine.TrackId,
	InvoiceLine.Quantity,
	InvoiceLine.UnitPrice
FROM Invoice
INNER JOIN InvoiceLine
	ON Invoice.InvoiceId = InvoiceLine.InvoiceId