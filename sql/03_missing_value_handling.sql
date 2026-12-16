
-- step 3: handling missing values

use retail_sales_project;

-- convert blank item values into NULL
update retail_sales_staging
set Item = null
where Item = '';

-- convert blank price values into NULL
update retail_sales_staging
set Price_Per_Unit = null
where Price_Per_Unit = '';

-- convert blank quantity values into NULL
update retail_sales_staging
set Quantity = null
where Quantity = '';

-- convert blank total spent values into NULL
update retail_sales_staging
set Total_Spent = null
where Total_Spent = '';

-- convert blank discount values into NULL
update retail_sales_staging
set Discount_Applied = null
where Discount_Applied = '';
