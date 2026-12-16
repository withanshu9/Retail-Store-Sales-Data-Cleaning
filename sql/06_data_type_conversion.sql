
-- step 6: data type conversion

use retail_sales_project;

-- convert transaction ID into varchar
alter table retail_sales_staging
modify column Transaction_ID varchar(50) not null;

-- set transaction ID as primary key
alter table retail_sales_staging
add primary key (Transaction_ID);

-- convert customer ID into varchar
alter table retail_sales_staging
modify column Customer_ID varchar(50) null;

-- convert price per unit into decimal
alter table retail_sales_staging
modify column Price_Per_Unit decimal(10,2) null;

-- convert quantity into integer
alter table retail_sales_staging
modify column Quantity int null;

-- convert total spent into decimal
alter table retail_sales_staging
modify column Total_Spent decimal(10,2) null;

-- convert transaction date into date
alter table retail_sales_staging
modify column Transaction_Date date null;

-- convert discount applied into boolean
alter table retail_sales_staging
modify column Discount_Applied boolean null;


update retail_sales_staging
set Discount_Applied = '1'
where Discount_Applied = 'True';

update retail_sales_staging
set Discount_Applied = '0'
where Discount_Applied = 'False';