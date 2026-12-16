
-- retail store sales data cleaning project
-- step 1: database and staging table setup

-- select the project database
use retail_sales_project;

-- create a staging table with the same structure as the raw table
create table retail_sales_staging like retail_sales;

-- copy the original data into the staging table
insert into retail_sales_staging
select *
from retail_sales;

-- check whether all records were copied
select count(*) as raw_records
from retail_sales;

select count(*) as staging_records
from retail_sales_staging;
