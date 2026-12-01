SELECT
	Genre.Name AS Genre_Name,
	SUM(InvoiceLine.Quantity) AS Total_Units_Sold,
	ROUND(
		SUM(InvoiceLine.Quantity * InvoiceLine.UnitPrice),
		2
	) AS Total_Revenue
FROM InvoiceLine
INNER JOIN Track
	ON InvoiceLine.TrackId = Track.TrackId
INNER JOIN Genre
	ON Track.GenreId = Genre.GenreId
GROUP BY Genre.GenreId, Genre.Name
ORDER BY Total_Revenue DESC;