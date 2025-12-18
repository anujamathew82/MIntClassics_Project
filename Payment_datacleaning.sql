SELECT     * FROM    payments;
    
-- check whether the customernumber,checknumber,paymentDate and amount is null
SELECT 
    *
FROM
    payments
WHERE
    customerNumber IS NULL
        OR checkNumber IS NULL
        OR paymentDate IS NULL
        OR amount IS NULL;
        -- No null values	
  
  
        -- trim the blank spaces
UPDATE payments 
SET 
    customerNumber = TRIM(customerNumber),
    checkNumber = TRIM(checkNumber),
    paymentDate = TRIM(paymentDate),
    amount = TRIM(amount);

