Question Set 3 – Advance
/* Q1. Find how much amount spent by each customer on artists? Write a query to return
customer name, artist name and total spent*/

SELECT 
    c.first_name || ' ' || c.last_name AS customer_name,
    ar.name AS artist_name,
    SUM(il.unit_price * il.quantity) AS total_spent
FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
JOIN invoice_line il ON i.invoice_id = il.invoice_id
JOIN track t ON il.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
GROUP BY c.customer_id, customer_name, ar.artist_id, ar.name
ORDER BY total_spent DESC;

/* Q2. We want to find out the most popular music Genre for each country. We determine the
most popular genre as the genre with the highest amount of purchases. Write a query
that returns each country along with the top Genre. For countries where the maximum
number of purchases is shared return all Genres*/

WITH genre_sales AS (
    SELECT 
        c.Country,
        g.Name AS genre,
        SUM(il.Quantity) AS purchases,
        RANK() OVER (
            PARTITION BY c.Country 
            ORDER BY SUM(il.Quantity) DESC
        ) AS rnk
    FROM Customer c
    JOIN Invoice i      ON c.CustomerId = i.CustomerId
    JOIN InvoiceLine il ON i.InvoiceId  = il.InvoiceId
    JOIN Track t        ON il.TrackId   = t.TrackId
    JOIN Genre g        ON t.GenreId    = g.GenreId
    GROUP BY c.Country, g.GenreId, g.Name
)
SELECT Country, genre, purchases
FROM genre_sales
WHERE rnk = 1
ORDER BY Country;


/* Q3: Write a query that determines the customer that has spent the most on music for each country. 
Write a query that returns the country along with the top customer and how much they spent. 
For countries where the top amount spent is shared, provide all customers who spent this amount. */

WITH customer_spend AS (
    SELECT 
        c.Country,
        c.FirstName || ' ' || c.LastName AS customer_name,
        SUM(il.UnitPrice * il.Quantity) AS total_spent,
        RANK() OVER (
            PARTITION BY c.Country 
            ORDER BY SUM(il.UnitPrice * il.Quantity) DESC
        ) AS rnk
    FROM Customer c
    JOIN Invoice i      ON c.CustomerId = i.CustomerId
    JOIN InvoiceLine il ON i.InvoiceId  = il.InvoiceId
    GROUP BY c.Country, c.CustomerId, c.FirstName, c.LastName
)
SELECT Country, customer_name, total_spent
FROM customer_spend
WHERE rnk = 1
ORDER BY Country;


