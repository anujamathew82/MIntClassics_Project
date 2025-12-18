SELECT 
    *
FROM
    offices;

-- Find duplicates ( No duplicates )
with cte as 
 (select *,row_number() over(partition by officeCode order by officeCode) as rn from offices)
 select * from cte where rn > 1;
 
 -- whether null values is present
SELECT 
    *
FROM
    offices
WHERE
    officeCode IS NULL OR city IS NULL
        OR phone IS NULL
        OR addressLine1 IS NULL
        OR addressLine2 IS NULL
        OR state IS NULL
        OR country IS NULL
        OR postalCode IS NULL
        OR territory IS NULL;
 
 -- trim the blank spaces (No rows affected)
UPDATE offices 
SET 
    officeCode = TRIM(officeCode),
    city = TRIM(city),
    phone = TRIM(phone),
    addressLine1 = TRIM(addressLine1),
    addressLine2 = TRIM(addressLine2),
    state = TRIM(state),
    country = TRIM(country),
    postalCode = TRIM(postalCode),
    territory = TRIM(territory);