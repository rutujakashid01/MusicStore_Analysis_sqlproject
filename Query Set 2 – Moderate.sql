Question Set 2 – Moderate
/* Q1.Write query to return the email, first name, last name, & Genre of all Rock Music
listeners. Return your list ordered alphabetically by email starting with A*/

SELECT DISTINCT
    c.email,
    c.first_name,
    c.last_name,
    g.name AS Genre
FROM customer c
JOIN invoice i
    ON c.customer_id = i.customer_id
JOIN invoice_line il
    ON i.invoice_id = il.invoice_id
JOIN track t
    ON il.track_id = t.track_id
JOIN genre g
    ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
ORDER BY c.email ASC;


/* Q2. Let's invite the artists who have written the most rock music in our dataset. Write a
query that returns the Artist name and total track count of the top 10 rock bands*/

SELECT artist.artist_id , artist.name,count(track.track_id) as total_songs
from track
join album on album.album_id = track.album_id
join artist on artist.artist_id = album.artist_id
join genre on genre.genre_id= track.genre_id
where genre.name = 'Rock'
group by artist.artist_id,artist.name
order by total_songs desc
limit 10


/* Q3. Return all the track names that have a song length longer than the average song length.
Return the Name and Milliseconds for each track. Order by the song length with the
longest songs listed first*/

select name , milliseconds from track
where milliseconds > (
select avg(milliseconds) as avg_track_length
 from track)
order by milliseconds desc
