-- =====================================================
-- Team 2 Capstone Project
-- SQL Business Insights + AI Summary Layer
-- Assigned to: Momina Ramzan
-- Responsibility: Data Cleaning and Derived Fields
-- Database: Chinook SQLite
-- =====================================================


-- SECTION 1: Customer Data Cleaning
-- Create full names, standardize emails,
-- and identify missing phone numbers.

SELECT
    CustomerId,
    FirstName,
    LastName,
    TRIM(FirstName) || ' ' || TRIM(LastName) AS FullName,
    LOWER(TRIM(Email)) AS CleanEmail,
    Country,
    City,
    CASE
        WHEN Phone IS NULL OR TRIM(Phone) = ''
        THEN 'Missing'
        ELSE 'Available'
    END AS PhoneStatus
FROM Customer;

-- SECTION 2: Invoice Date Cleaning
-- Extract year, month, and day from invoice dates.


SELECT
      InvoiceId,
    CustomerId,
    InvoiceDate AS OriginalInvoiceDate,

    DATE(InvoiceDate) AS CleanInvoiceDate,

    STRFTIME('%Y', InvoiceDate) AS InvoiceYear,

    STRFTIME('%m', InvoiceDate) AS InvoiceMonth,

    STRFTIME('%d', InvoiceDate) AS InvoiceDay,

    ROUND(Total, 2) AS CleanInvoiceTotal

FROM Invoice;


-- SECTION 3: Track Duration
-- Convert milliseconds into minutes and seconds.


SELECT
    TrackId,
    Name AS TrackName,
    Milliseconds AS OriginalDurationMs,
    ROUND(Milliseconds / 60000.0, 2) AS DurationMinutes,
    ROUND(Milliseconds / 1000.0, 2) AS DurationSeconds,
    UnitPrice
FROM Track;


-- SECTION 4: Customer Purchase Summary
-- Calculate invoice count, total spending,
-- and last purchase date.


SELECT
    c.CustomerId,
    TRIM(c.FirstName) || ' ' || TRIM(c.LastName) AS FullName,
    LOWER(TRIM(c.Email)) AS CleanEmail,
    COUNT(i.InvoiceId) AS TotalInvoices,
    ROUND(COALESCE(SUM(i.Total), 0), 2) AS TotalSpent,
    MAX(DATE(i.InvoiceDate)) AS LastPurchaseDate
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email
ORDER BY TotalSpent DESC;


-- SECTION 5: Customer Purchase Recency
-- Calculate days since the last purchase.


SELECT
    c.CustomerId,
    TRIM(c.FirstName) || ' ' || TRIM(c.LastName) AS FullName,
    MAX(DATE(i.InvoiceDate)) AS LastPurchaseDate,
    CAST(
        JULIANDAY('now') - JULIANDAY(MAX(DATE(i.InvoiceDate)))
        AS INTEGER
    ) AS DaysSinceLastPurchase
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY DaysSinceLastPurchase DESC;



-- SECTION 6: Invoice Line Revenue
-- Calculate line-level revenue using price and quantity.


SELECT
    InvoiceLineId,
    InvoiceId,
    TrackId,
    UnitPrice,
    Quantity,
    ROUND(UnitPrice * Quantity, 2) AS LineTotal
FROM InvoiceLine;

-- =====================================================
-- SECTION 7: Data Quality Findings
-- =====================================================

-- Customer table:
-- 59 records checked.
-- 1 customer (CustomerId 45) has a missing phone number.
-- Original value preserved as NULL.

-- Track table:
-- 3,503 records checked.
-- 977 tracks have missing composer information.
-- Missing composer values were not replaced.

-- Other checked fields:
-- No missing values found in the tested fields
-- of Invoice, Album, Artist, Genre, MediaType,
-- Employee, and Playlist.

-- Relationship checks:
-- No invalid references found in the tested
-- Invoice, InvoiceLine, and PlaylistTrack relationships.