# IKEA-DASHBORAD

# IKEA Gifting: Customer Analytics and RFM Segmentation
*An end-to-end data analytics project using SQL, Python, and Power BI*

**Author:** Divyanshu Kumar

---

## Disclaimer
**IKEA Gifting** is a fictional company name created for this portfolio project and is not affiliated with the real IKEA corporation. All metrics are derived from a public, anonymized dataset for educational purposes.

---

## Project Overview
This project turns raw, messy transactional data into a decision-ready Power BI dashboard for a fictional UK-based gifting brand, **IKEA Gifting**. It follows an end-to-end analytics workflow: defining business requirements, cleaning raw data in SQL, segmenting customers in Python, and visualizing insights in Power BI.

---

## Business Problem & Questions
Leadership lacks visibility into customer value and churn, making retention efforts reactive. This analysis answers:
- Who are our most valuable customers, and how much revenue do they generate?
- Which customers are at risk of churning?
- How do customer value and retention trend over time and across countries?
- What targeted actions should the business take for each segment?

---

## Key Findings
- **80/20 Revenue Concentration:** **Champions** (~22% of customers) generate nearly **68% of total revenue**.
- **High Churn Risk:** Overall churn is **50.86%** (based on a 90-day inactivity threshold).
- **Clear Value Gap:** Average customer value ranges from a few hundred for *Lost* customers to several thousand for *Champions*.
- **Q4 Seasonality:** Revenue spikes consistently in Q4, driven by holiday gifting demand.

---

## Dataset
- **Name:** Online Retail II (UCI Machine Learning Repository)
- **Scope:** 1,067,371 raw transaction rows (Dec 2009 – Dec 2011) from a UK online giftware retailer.

---

## Tools Used
- **SQL Server / SSMS:** Data import, type conversion, date standardization, and duplicate removal
- **Python (pandas) & Jupyter Notebook:** RFM calculation, customer scoring, segmentation, and churn flagging
- **Power BI & DAX:** Interactive 3-page dashboard, custom measures, and dynamic filters

---

## Project Workflow
1. **Requirements:** Defined business questions, KPIs, and churn rules before touching the data.
2. **Data Cleaning (SQL):** Fixed mixed date formats, converted data types, and removed 32,907 exact duplicates.
3. **RFM Segmentation (Python):** Scored 5,881 customers (1–5 scale) on Recency, Frequency, and Monetary value, grouped them into 6 segments (*Champions, Loyal, At Risk, New, Needs Attention, Lost*), and added a 90-day churn flag.
4. **Dashboarding (Power BI):** Merged segments with transaction data into a unified table to build a 3-page interactive report.

---

## Dashboard Pages
- **Page 1 — Home:** Project title, navigation buttons, and a KPI/RFM glossary.
- **Page 2 — Business Overview:** Headline KPIs (Customers, Revenue, Churn %, Avg Value), revenue/customer toggle, and trend charts filterable by date, country, and segment.
- **Page 3 — RFM Analysis:** Segment performance breakdown (counts, revenue, average R/F/M scores) and churn trends over time.

##Screenshort

![Dashboard preview](https://github.com/Divyanshu-sah/IKEA-DASHBORAD/blob/main/Overview%20Dashboard.png?raw=true)


## Sample Code

### SQL: Fixing Mixed Date Formats
```sql
SELECT
    Invoice, StockCode, Description, Quantity,
    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105)
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country
INTO dbo.RetailCombined
FROM dbo.[Year 2009-2010];







