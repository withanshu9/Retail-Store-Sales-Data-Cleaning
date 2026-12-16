select * from retail_store_sales_finalRaw;

alter table retail_store_sales_finalRaw
rename to retail_sales;

select * from retail_Sales;

alter table retail_sales
rename column `transaction ID` to Transaction_ID;

alter table retail_sales
rename column `Customer ID` to Customer_ID;

alter table retail_sales
rename column `Price Per Unit` to Price_Per_Unit;

alter table retail_sales
rename column `Total Spent` to Total_spent;

alter table retail_sales
rename column `Payment Method` to Payment_Method;

alter table retail_sales
rename column `Transaction Date` to Transaction_Date;

alter table retail_sales
rename column `Payment Method` to Payment_Method;

alter table retail_sales
rename column `Discount Applied` to Discount_Applied;



DESCRIBE retail_sales;

CREATE TABLE retail_sales_staging
LIKE retail_sales;

select * from retail_sales_staging;
INSERT INTO retail_sales_staging
SELECT *
FROM retail_sales;

SELECT COUNT(*) AS original_count
FROM retail_sales;

SELECT COUNT(*) AS staging_count
FROM retail_sales_staging;

DESCRIBE retail_sales_staging;

SELECT DISTINCT Category
FROM retail_sales_staging
ORDER BY Category;

select * from retail_sales_staging;

alter table retail_sales_staging
rename COLUMN `Payment Method` to Payment_method;

SELECT DISTINCT Payment_Method
FROM retail_sales_staging
ORDER BY Payment_Method;

SELECT DISTINCT Location
FROM retail_sales_staging
ORDER BY Location;

select
    count(*) as total_records,
    sum(case when item is null then 1 else 0 end) as missing_item
from retail_sales_staging;

select *
from retail_sales_staging
where Item is null;

select count(*) as missing_items
from retail_sales_staging
where Item is null;
select *
from retail_sales_staging
where Item = '';

select count(*) as no_missing_items
from retail_sales_staging
where item = '';

select count(*) as no_missing_items
from retail_sales_staging
where item != '' and trim(item)='';

select count(*) as no_ppu
from retail_sales_staging
where Price_Per_Unit = '';

select count(*) as no_quantity
from retail_sales_staging
where quantity = '';

select count(*) as missing_total_spent
from retail_sales_staging
where Total_Spent = '';

select count(*) as missing_discount
from retail_sales_staging
where Discount_Applied = '';

select count(*) as missing_customer_id
from retail_sales_staging
where Customer_ID = '';

select count(*) as missing_transaction_id
from retail_sales_staging
where Transaction_ID = '';

select count(*) as missing_category
from retail_sales_staging
where Category = '';

select count(*) as missing_payment_method
from retail_sales_staging
where Payment_Method = '';

select count(*) as missing_payment_method
from retail_sales_staging
where Payment_Method = '';

select count(*) as missing_transaction_date
from retail_sales_staging
where Transaction_Date = '';

select distinct Discount_Applied
from retail_sales_staging
where Discount_Applied != '';

select * from retail_sales_staging;

select
    Discount_Applied,
    count(*) as total_records
from retail_sales_staging
group by Discount_Applied;

select
    Discount_Applied,
    count(*) as total_records,
    avg(cast(Total_Spent as decimal(10,2))) as average_spent
from retail_sales_staging
where Total_Spent != ''
group by Discount_Applied;

select
    count(*) as total_missing_discount,
    count(case when Price_Per_Unit = '' then 1 end) as missing_price,
    count(case when Quantity = '' then 1 end) as missing_quantity,
    count(case when Total_Spent = '' then 1 end) as missing_total_spent
from retail_sales_staging
where Discount_Applied = '';

select
    Category,
    count(*) as missing_items
from retail_sales_staging
where Item = ''
group by Category
order by missing_items desc;

select
    count(*) as total_missing_items,
    count(case when Price_Per_Unit = '' then 1 end) as missing_price,
    count(case when Quantity = '' then 1 end) as missing_quantity,
    count(case when Total_Spent = '' then 1 end) as missing_total
from retail_sales_staging
where Item = '';

select
    count(*) as missing_item_and_price
from retail_sales_staging
where Item = ''
  and Price_Per_Unit = '';
  
  select count(*) as missing_items
from retail_sales_staging
where Item is null;

select count(*) as empty_items
from retail_sales_staging
where Item = '';

select Item, length(Item) as item_length
from retail_sales_staging
where Item = ''
limit 5;

show keys from retail_sales_staging;
describe retail_sales_staging;

select
    count(*) as total_records,
    count(distinct Transaction_ID) as unique_transactions
from retail_sales_staging;

alter table retail_sales_staging
add primary key (transaction_id);

alter table retail_sales_staging
modify column Transaction_ID varchar(50) not null;

describe  retail_sales_staging;

update retail_sales_staging
set Item = null
where Item = '';

set sql_safe_updates = 0;

select count(*) as missing_items
from retail_sales_staging
where Item is null;

update retail_sales_staging
set Price_Per_Unit = null
where Price_Per_Unit = '';

select count(*) as missing_price
from retail_sales_staging
where Price_Per_Unit is null;
select * from retail_sales_staging;

select * from retail_sales_staging
where Quantity = '';

update retail_sales_staging
set Quantity = null
where Quantity = '';

select count(*) as missing_quantity
from retail_sales_staging
where Quantity is null;

update retail_sales_staging
set Total_Spent = null
where Total_Spent = '';

select count(*) as missing_total_spent
from retail_sales_staging
where Total_Spent is null;

update retail_sales_staging
set Discount_Applied = null
where Discount_Applied = '';

select count(*) as missing_discount
from retail_sales_staging
where Discount_Applied is null;

use retail_sales_project;

select count(*) as total_records
from retail_sales_staging;

select
    Transaction_ID,
    count(*) as occurrence
from retail_sales_staging
group by Transaction_ID
having count(*) > 1;

select
    Transaction_ID,
    Customer_ID,
    Category,
    Item,
    Price_Per_Unit,
    Quantity,
    Total_Spent,
    Payment_Method,
    Location,
    Transaction_Date,
    Discount_Applied,
    count(*) as occurrence
from retail_sales_staging
group by
    Transaction_ID,
    Customer_ID,
    Category,
    Item,
    Price_Per_Unit,
    Quantity,
    Total_Spent,
    Payment_Method,
    Location,
    Transaction_Date,
    Discount_Applied
having count(*) > 1;

select
    Payment_Method,
    count(*) as total_records
from retail_sales_staging
group by Payment_Method
order by total_records desc;

select *
from retail_sales_staging
where Payment_Method != trim(Payment_Method);


select
    Category,
    count(*) as total_records
from retail_sales_staging
group by Category
order by total_records desc;

select *
from retail_sales_staging
where Category != trim(Category);


select
    Location,
    count(*) as total_records
from retail_sales_staging
group by Location;

select distinct Item
from retail_sales_staging
where Item is not null
order by Item;

select
    min(Transaction_Date) as earliest_date,
    max(Transaction_Date) as latest_date
from retail_sales_staging;

select count(*) as invalid_dates
from retail_sales_staging
where str_to_date(Transaction_Date, '%Y-%m-%d') is null
  and Transaction_Date is not null;

select Price_Per_Unit
from retail_sales_staging
where Price_Per_Unit is not null
  and Price_Per_Unit not regexp '^[0-9]+(\.[0-9]+)?$';
  
  select Quantity
from retail_sales_staging
where Quantity is not null
  and Quantity not regexp '^[0-9]+$';
  select Total_Spent
  
from retail_sales_staging
where Total_Spent is not null
  and Total_Spent not regexp '^[0-9]+(\.[0-9]+)?$';
alter table retail_sales_staging
modify column Price_Per_Unit decimal(10,2) null;

alter table retail_sales_staging
modify column Quantity int null;

alter table retail_sales_staging
modify column Total_Spent decimal(10,2) null;

describe retail_sales_staging;

alter table retail_sales_staging
modify column Transaction_Date date null;

alter table retail_sales_staging
modify column Customer_ID varchar(50) null;

update retail_sales_staging
set Discount_Applied = '1'
where Discount_Applied = 'True';

set sql_safe_updates = 0;

update retail_sales_staging
set Discount_Applied = '0'
where Discount_Applied = 'False';

alter table retail_sales_staging
modify column Discount_Applied boolean null;

describe retail_sales_staging;

select
    Discount_Applied,
    count(*) as total_records
from retail_sales_staging
group by Discount_Applied;

select count(*) as total_records
from retail_sales_staging;

select count(*) as mismatched_records
from retail_sales_staging
where Price_Per_Unit is not null
  and Quantity is not null
  and Total_Spent is not null
  and Total_Spent != Price_Per_Unit * Quantity;
  
  select *
from retail_sales_staging
where Price_Per_Unit <= 0
   or Quantity <= 0
   or Total_Spent <= 0;
   
   select
    Item,
    count(distinct Category) as category_count
from retail_sales_staging
where Item is not null
group by Item
having count(distinct Category) > 1;

select
    Item,
    count(distinct Price_Per_Unit) as different_prices
from retail_sales_staging
where Item is not null
  and Price_Per_Unit is not null
group by Item
having count(distinct Price_Per_Unit) > 1;

select count(*) as missing_customer_ids
from retail_sales_staging
where Customer_ID is null
   or trim(Customer_ID) = '';









































