--check customer id

select count(*) as missing_id
from retail_combined 
where customer_id is null;

--negative quantity

select count(*) as negative_value
from retail_combined
where quantity <= 0;

-- missing discription
select count(*) as missing_description
from retail_combined
where description is null;

--check duplicate value

select invoice,stockcode,description,invoicedate,price, customer_id,country,
count(*) as duplicate_value
from retail_combined

group by invoice,stockcode,description,invoicedate,price, customer_id,country
having count(*) >= 1;