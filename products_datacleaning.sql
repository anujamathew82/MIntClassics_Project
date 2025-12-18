select * from products;

-- Find duplicates ( no duplicates )
with cte as 
 (select *,row_number() over(partition by productCode order by productCode) as rn from products)
 select * from cte where rn > 1;
 
 -- Check if the productcode is correct
select distinct productCode from products where productCode not like 'S%';

-- Trim the blank spaces
update products set 
productCode= trim(productCode),
productName =trim(ProductName),
productLine=trim(productLine),
productScale= trim(productScale),
productVendor=trim(productVendor),
productDescription=trim(productDescription),
quantityInStock=trim(quantityInStock),
warehouseCode=trim(warehouseCode),
buyPrice=trim(buyPrice),
MSRP=trim(MSRP);

-- check whether is null
SELECT 
    *
FROM
    products
WHERE
    productCode IS NULL
        OR productName IS NULL
        OR productLine IS NULL
        OR productScale IS NULL
        OR productVendor IS NULL
        OR productDescription IS NULL
        OR quantityInStock IS NULL
        OR warehouseCode IS NULL
        OR buyPrice IS NULL
        OR MSRP IS NULL;

 