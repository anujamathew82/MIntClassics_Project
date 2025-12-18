SELECT 
    *
FROM
    employees;

-- Find duplicates ( No duplicates )
with cte as 
 (select *,row_number() over(partition by employeeNumber order by employeeNumber) as rn from employees)
 select * from cte where rn >1;
-- check whether there is any null values (one row affected)
SELECT 
    *
FROM
    employees
WHERE
    employeeNumber IS NULL
        OR lastName IS NULL
        OR firstName IS NULL
        OR extension IS NULL
        OR email IS NULL
        OR officeCode IS NULL
        OR reportsTo IS NULL
        OR jobTitle IS NULL;
        
        
        
-- trim the blank spaces (No rows affected)
UPDATE employees 
SET 
    employeeNumber = TRIM(employeeNumber),
    lastName = TRIM(lastName),
    firstName = TRIM(firstName),
    extension = TRIM(extension),
    email = TRIM(email),
    officeCode = TRIM(officeCode),
    reportsTo = TRIM(reportsTo),
    jobTitle = TRIM(jobTitle);