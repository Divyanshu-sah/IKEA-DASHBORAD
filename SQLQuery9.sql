--duplicate and produce the final cleaned tables

WITH Deduped AS (
    SELECT *,
        ROW_NUMBER() OVER(
            PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
            ORDER BY (SELECT NULL)
        ) AS RowNum
    FROM dbo.retail_combined
)
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
INTO dbo.retail_cleaned
FROM Deduped
WHERE RowNum = 1;