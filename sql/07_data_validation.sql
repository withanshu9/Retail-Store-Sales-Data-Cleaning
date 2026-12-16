
-- step 7: final data validation

use retail_sales_project;

-- verify total records
select count(*) as total_records
from retail_sales_staging;

-- check for missing customer IDs
select count(*) as missing_customer_ids
from retail_sales_staging
where Customer_ID is null
   or trim(Customer_ID) = '';

-- check for zero or negative numeric values
select *
from retail_sales_staging
where Price_Per_Unit <= 0
   or Quantity <= 0
   or Total_Spent <= 0;

-- validate total spent calculation
select count(*) as mismatched_records
from retail_sales_staging
where Price_Per_Unit is not null
  and Quantity is not null
  and Total_Spent is not null
  and Total_Spent != Price_Per_Unit * Quantity;

-- check whether an item belongs to multiple categories
select Item, count(distinct Category) as category_count
from retail_sales_staging
where Item is not null
group by Item
having count(distinct Category) > 1;

-- check whether an item has multiple prices
select Item, count(distinct Price_Per_Unit) as different_prices
from retail_sales_staging
where Item is not null
  and Price_Per_Unit is not null
group by Item
having count(distinct Price_Per_Unit) > 1;
