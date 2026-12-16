
-- step 2: missing value analysis

use retail_sales_project;

-- check total records
select count(*) as total_records
from retail_sales_staging;

-- check missing values in item
select count(*) as missing_item
from retail_sales_staging
where Item is null or trim(Item) = '';

-- check missing values in price per unit
select count(*) as missing_price
from retail_sales_staging
where Price_Per_Unit is null;

-- check missing values in quantity
select count(*) as missing_quantity
from retail_sales_staging
where Quantity is null;

-- check missing values in total spent
select count(*) as missing_total_spent
from retail_sales_staging
where Total_Spent is null;

-- check missing values in discount applied
select count(*) as missing_discount
from retail_sales_staging
where Discount_Applied is null;
