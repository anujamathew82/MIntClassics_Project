SELECT 
    *
FROM
    customers;

-- Find duplicates ( No duplicates )
with cte as 
 (select *,row_number() over(partition by customerNumber order by customerNumber) as rn from customers)
 select * from cte where rn > 1;
 
 -- check whetehr there is null( cosnition 1: when salesRep is null then creditlimit is 0 and condition 2: addressline,state and postalcode is null )
SELECT 
    *
FROM
    customers
WHERE
    customerNumber IS NULL
        OR customerName IS NULL
        OR contactLastName IS NULL
        OR contactFirstName IS NULL
        OR phone IS NULL
        OR addressLine1 IS NULL
        OR addressLine2 IS NULL
        OR city IS NULL
        OR state IS NULL
        OR postalCode IS NULL
        OR country IS NULL
        OR salesRepEmployeeNumber IS NULL
        OR creditLimit IS NULL;
 
 -- Trim the blank spaces (51 rows affected)
UPDATE customers 
SET 
    customerName = TRIM(customerName),
    customerNumber = TRIM(customerNumber),
    contactLastName = TRIM(contactLastName),
    contactFirstName = TRIM(contactFirstName),
    phone = TRIM(phone),
    addressLine1 = TRIM(addressLine1),
    addressLine2 = TRIM(addressLine2),
    city = TRIM(city),
    state = TRIM(state),
    postalCode = TRIM(postalCode),
    country = TRIM(country),
    salesRepEmployeeNumber = TRIM(salesRepEmployeeNumber),
    creditLimit = TRIM(creditLimit);
 
 
 
