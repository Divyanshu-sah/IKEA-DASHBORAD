select(count(*)) as table_row from retail_combined;
select(count(*)) as failed_dates from retail_combined
where invoicedate is null;
select(count(*)) as failed_price from retail_combined
where price is null;