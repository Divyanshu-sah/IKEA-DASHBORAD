
USE [EcommerceCustomerAnalytics];
GO

-- Delete the existing combined table if it exists
DROP TABLE IF EXISTS dbo.retail_combined;
GO

-- Combine both yearly datasets
SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,

    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 105),
        TRY_CONVERT(datetime2, InvoiceDate, 101)
    ) AS InvoiceDate,

    TRY_CONVERT(decimal(10,2), Price) AS Price,

    Customer_ID,
    Country,

    '2009-2010' AS SourceSheet

INTO dbo.retail_combined

FROM dbo.[year 2009-2010]

UNION ALL

SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,

    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 105),
        TRY_CONVERT(datetime2, InvoiceDate, 101)
    ) AS InvoiceDate,

    TRY_CONVERT(decimal(10,2), Price) AS Price,

    Customer_ID,
    Country,

    '2010-2011' AS SourceSheet

FROM dbo.[year 2010-2011];
GO

-- Verify the combined data
SELECT TOP 100 *
FROM dbo.retail_combined;
GO

-- Check total number of rows
SELECT COUNT(*) AS TotalRows
FROM dbo.retail_combined;
GO
