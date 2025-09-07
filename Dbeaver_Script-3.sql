SELECT 
	il.InvoiceId
	, g.GenreId 
	, c.CustomerId
	, c.FirstName
	,c.LastName
FROM InvoiceLine il 
LEFT JOIN Track t ON il.TrackId =t.TrackId
LEFT JOIN Genre g ON t.GenreId =g.GenreId
LEFT JOIN Invoice i ON il.InvoiceId =i.InvoiceId
LEFT JOIN Customer c ON i.CustomerId =c.CustomerId;

SELECT *
FROM Track t;

SELECT 
	c.CustomerId
	, c.FirstName 
	, c.LastName 
	,COUNT (DISTINCT g.GenreId) AS nab_genres
FROM InvoiceLine il 
LEFT JOIN Track t ON il.TrackId =t.TrackId
LEFT JOIN Genre g ON t.GenreId =g.GenreId
LEFT JOIN Invoice i ON il.InvoiceId =i.InvoiceId
LEFT JOIN Customer c ON i.CustomerId =c.CustomerId
GROUP BY 1,2,3
HAVING COUNT (DISTINCT g.GenreId) >=3
ORDER BY 4 DESC
