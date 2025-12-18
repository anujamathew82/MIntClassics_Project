SELECT * FROM mintclassics.orders;

-- finding duplicates

with cte as 
 (select *,row_number() over(partition by orderNumber order by orderNumber) as rn from orders)
 select * from cte where rn > 1;
-- no duplicates
 
-- --------------------------------------------------------------------------------------------------------------------------------------------
 
-- update orders by trimming
update orders
set 
	orderNumber = trim(orderNumber),
    orderDate = trim(orderDate),
    requiredDate = trim(requiredDate),
    shippedDate = trim(shippedDate),
    status = trim(status),
    comments = trim(comments),
    customerNumber = trim(customerNumber);
 -- data trimmed, 1 row affected
 
 -- --------------------------------------------------------------------------------------------------------------------------------------------

select distinct status from orders;
-- 6 different statuses found

-- --------------------------------------------------------------------------------------------------------------------------------------------

-- checking if there's any null values in the dates

select * from orders where orderDate is null or requiredDate is null or shippedDate is null;
-- shippedDate has null values and the status is either On Hold, In Process or Cancelled which is relevant in the table

-- --------------------------------------------------------------------------------------------------------------------------------------------

--  checking for null values in orderNumber, status, customerNumber

select * from orders where orderNumber is null or status is null or customerNumber is null;
-- no null values

-- --------------------------------------------------------------------------------------------------------------------------------------------

select * from orders;