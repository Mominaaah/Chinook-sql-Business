-- =====================================================================
-- Team 2 Capstone: Chinook SQL Business Insights
-- Section: Core business queries & multi-table joins (Noor Fatima Azeem)
-- Database: Chinook (SQLite version; also runs on PostgreSQL/MySQL with
--           minor changes to date functions, noted where relevant)
-- =====================================================================


-- ---------------------------------------------------------------------
-- Q1. Revenue by country
-- Business question: Which markets bring in the most money?
-- Tables: Invoice + Customer (customer's country, not billing country)
-- ---------------------------------------------------------------------
SELECT
    c.Country,
    COUNT(DISTINCT c.CustomerId)          AS customers,
    COUNT(i.InvoiceId)                    AS invoices,
    ROUND(SUM(i.Total), 2)                AS total_revenue,
    ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2) AS revenue_per_customer
FROM Customer c
JOIN Invoice  i ON i.CustomerId = c.CustomerId
GROUP BY c.Country
ORDER BY total_revenue DESC;


-- ---------------------------------------------------------------------
-- Q2. Top 10 customers by lifetime spend
-- Business question: Who are our best customers, and who looks after them?
-- Tables: Customer + Invoice + Employee (support rep)
-- ---------------------------------------------------------------------
SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName      AS customer_name,
    c.Country,
    e.FirstName || ' ' || e.LastName      AS support_rep,
    COUNT(i.InvoiceId)                    AS purchases,
    ROUND(SUM(i.Total), 2)                AS lifetime_spend
FROM Customer c
JOIN Invoice  i ON i.CustomerId   = c.CustomerId
JOIN Employee e ON e.EmployeeId   = c.SupportRepId
GROUP BY c.CustomerId
ORDER BY lifetime_spend DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- Q3. Best-selling genres
-- Business question: Which genres earn the most?
-- Tables: InvoiceLine + Track + Genre
-- Note: revenue comes from InvoiceLine (UnitPrice * Quantity), NOT
--       Invoice.Total, because one invoice can contain many genres.
-- ---------------------------------------------------------------------
SELECT
    g.Name                                        AS genre,
    SUM(il.Quantity)                              AS tracks_sold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2)     AS revenue,
    ROUND(100.0 * SUM(il.UnitPrice * il.Quantity)
          / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS pct_of_revenue
FROM InvoiceLine il
JOIN Track t ON t.TrackId = il.TrackId
JOIN Genre g ON g.GenreId = t.GenreId
GROUP BY g.Name
ORDER BY revenue DESC;


-- ---------------------------------------------------------------------
-- Q4. Top 10 best-selling artists
-- Business question: Which artists drive sales?
-- Tables: InvoiceLine + Track + Album + Artist (4-table join)
-- ---------------------------------------------------------------------
SELECT
    ar.Name                                       AS artist,
    COUNT(DISTINCT al.AlbumId)                    AS albums_sold_from,
    SUM(il.Quantity)                              AS tracks_sold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2)     AS revenue
FROM InvoiceLine il
JOIN Track  t  ON t.TrackId   = il.TrackId
JOIN Album  al ON al.AlbumId  = t.AlbumId
JOIN Artist ar ON ar.ArtistId = al.ArtistId
GROUP BY ar.ArtistId
ORDER BY revenue DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- Q5. Sales by employee (support rep)
-- Business question: Which sales rep's customers generate the most revenue?
-- Tables: Employee + Customer + Invoice
-- Note: in Chinook, a "sale" is credited to the customer's SupportRepId.
-- ---------------------------------------------------------------------
SELECT
    e.EmployeeId,
    e.FirstName || ' ' || e.LastName      AS sales_rep,
    e.Title,
    COUNT(DISTINCT c.CustomerId)          AS customers_managed,
    COUNT(i.InvoiceId)                    AS invoices,
    ROUND(SUM(i.Total), 2)                AS total_sales,
    ROUND(AVG(i.Total), 2)                AS avg_invoice_value
FROM Employee e
JOIN Customer c ON c.SupportRepId = e.EmployeeId
JOIN Invoice  i ON i.CustomerId   = c.CustomerId
GROUP BY e.EmployeeId
ORDER BY total_sales DESC;


-- ---------------------------------------------------------------------
-- Q6. Top genre in each country  (beyond-the-obvious question)
-- Business question: Which genres sell in which countries?
-- Tables: InvoiceLine + Invoice + Customer + Track + Genre (5-table join)
-- Uses a CTE + RANK() window function to keep only each country's #1.
-- ---------------------------------------------------------------------
WITH genre_country AS (
    SELECT
        c.Country,
        g.Name                                    AS genre,
        ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS revenue
    FROM InvoiceLine il
    JOIN Invoice  i ON i.InvoiceId  = il.InvoiceId
    JOIN Customer c ON c.CustomerId = i.CustomerId
    JOIN Track    t ON t.TrackId    = il.TrackId
    JOIN Genre    g ON g.GenreId    = t.GenreId
    GROUP BY c.Country, g.Name
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY Country ORDER BY revenue DESC) AS genre_rank
    FROM genre_country
)
SELECT Country, genre AS top_genre, revenue
FROM ranked
WHERE genre_rank = 1
ORDER BY revenue DESC;


-- ---------------------------------------------------------------------
-- Q7. Yearly revenue trend
-- Business question: How are sales trending?
-- SQLite: strftime('%Y', ...); PostgreSQL: EXTRACT(YEAR FROM ...)
-- ---------------------------------------------------------------------
SELECT
    strftime('%Y', InvoiceDate)           AS year,
    COUNT(*)                              AS invoices,
    ROUND(SUM(Total), 2)                  AS revenue
FROM Invoice
GROUP BY year
ORDER BY year;


-- ---------------------------------------------------------------------
-- Q8. Media type sales  (beyond-the-obvious question)
-- Business question: Are customers buying audio or video, and which format?
-- Tables: InvoiceLine + Track + MediaType
-- ---------------------------------------------------------------------
SELECT
    m.Name                                        AS media_type,
    SUM(il.Quantity)                              AS units_sold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2)     AS revenue
FROM InvoiceLine il
JOIN Track     t ON t.TrackId     = il.TrackId
JOIN MediaType m ON m.MediaTypeId = t.MediaTypeId
GROUP BY m.Name
ORDER BY revenue DESC;


-- ---------------------------------------------------------------------
-- Q9. Unsold catalogue by genre  (beyond-the-obvious question)
-- Business question: How much of our catalogue has never sold at all?
-- Uses a LEFT JOIN: tracks with no matching InvoiceLine have NULLs.
-- ---------------------------------------------------------------------
SELECT
    g.Name                                        AS genre,
    COUNT(DISTINCT t.TrackId)                     AS tracks_in_catalogue,
    COUNT(DISTINCT t.TrackId) - COUNT(DISTINCT il.TrackId) AS tracks_never_sold,
    ROUND(100.0 * (COUNT(DISTINCT t.TrackId) - COUNT(DISTINCT il.TrackId))
          / COUNT(DISTINCT t.TrackId), 1)          AS pct_never_sold
FROM Track t
JOIN Genre g             ON g.GenreId  = t.GenreId
LEFT JOIN InvoiceLine il ON il.TrackId = t.TrackId
GROUP BY g.Name
ORDER BY tracks_never_sold DESC;
