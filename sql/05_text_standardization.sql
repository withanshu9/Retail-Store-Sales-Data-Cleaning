
-- step 5: text standardization checks

use retail_sales_project;

-- check distinct payment methods
select Payment_method, count(*) as total_records
from retail_sales_staging
group by Payment_method;

-- check for extra spaces in payment methods
select *
from retail_sales_staging
where Payment_method != trim(Payment_method);

-- check distinct product categories
select Category, count(*) as total_records
from retail_sales_staging
group by Category;

-- check for extra spaces in categories
select *
from retail_sales_staging
where Category != trim(Category);

-- check distinct locations
select distinct Location
from retail_sales_staging;

-- check distinct item values
select distinct Item
from retail_sales_staging
order by Item;
