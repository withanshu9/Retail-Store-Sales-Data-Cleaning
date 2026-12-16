
-- step 4: duplicate checks

use retail_sales_project;

-- check for duplicate transaction IDs
select Transaction_ID, count(*) as duplicate_count
from retail_sales_staging
group by Transaction_ID
having count(*) > 1;

-- check for completely duplicated records
select
    Transaction_ID,
    Customer_ID,
    Category,
    Item,
    Price_Per_Unit,
    Quantity,
    Total_Spent,
    Payment_method,
    Location,
    Transaction_Date,
    Discount_Applied,
    count(*) as duplicate_count
from retail_sales_staging
group by
    Transaction_ID,
    Customer_ID,
    Category,
    Item,
    Price_Per_Unit,
    Quantity,
    Total_Spent,
    Payment_method,
    Location,
    Transaction_Date,
    Discount_Applied
having count(*) > 1;
