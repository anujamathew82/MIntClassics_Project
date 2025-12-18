SELECT * FROM mintclassics.orderdetails;

-- finding duplicates

with cte as 
 (select *,row_number() over(partition by orderNumber, productCode order by orderNumber) as rn from orderdetails)
 select * from cte where rn > 1;
-- no duplicates
 
-- --------------------------------------------------------------------------------------------------------------------------------------------

-- update orderdetails by trimming

update orderdetails
set 
	orderNumber = trim(orderNumber),
    productCode = trim(productCode),
    quantityOrdered = trim(quantityOrdered),
    priceEach = trim(priceEach),
    orderLineNumber = trim(orderLineNumber);
 -- no rows affected
 
 -- --------------------------------------------------------------------------------------------------------------------------------------------
 
 -- Check if the productCode is correct
 
select distinct productCode from orderDetails where productCode not like 'S%';
-- no rows affected

-- --------------------------------------------------------------------------------------------------------------------------------------------

-- finding if there are duplicate productCode

with cte as 
 (select *,row_number() over(partition by productCode order by quantityOrdered) as rn from orderdetails)
 select * from cte where rn > 1;
-- There are multiple orders per productCode 

select productCode, sum(quantityOrdered) as productTotal from orderDetails
group by productCode
order by productTotal desc;
-- Top selling : 'S18_2319'
-- Least selling: 'S18_4933'

-- --------------------------------------------------------------------------------------------------------------------------------------------

-- checking null values

select * from orderdetails where orderNumber is null or productCode is null or quantityOrdered is null or priceEach is null or orderLineNumber is null;
-- no null values

-- --------------------------------------------------------------------------------------------------------------------------------------------

select * from orderdetails;