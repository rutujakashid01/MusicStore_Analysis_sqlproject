Question Set 1 - Easy
--Q1: Who is the senior most employee based on job title?

Select *From employee
Order by levels desc
limit 1

--Q2. Which countries have the most Invoices?

Select Count(*) as cn, billing_country
From invoice 
Group by billing_country
Order by cn desc

--Q3.What are top 3 values of total invoice?

Select total 
From invoice
Order by total desc 
limit 3


/* Q4. Which city has the best customers? We would like to throw a promotional Music
Festival in the city we made the most money. Write a query that returns one city that
has the highest sum of invoice totals. Return both the city name & sum of all invoice
totals*/

Select Sum(total) as invoice_total , billing_city 
From invoice
group by billing_city
order by invoice_total desc


/* Q5. Who is the best customer? The customer who has spent the most money will be
declared the best customer. Write a query that returns the person who has spent the
most money*/

Select customer.customer_id , customer.first_name , customer.last_name, Sum(invoice.total) as total
From customer
join invoice on customer.customer_id = invoice.customer_id
group by customer.customer_id
order by total desc
limit 1



