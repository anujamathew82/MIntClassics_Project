use mintclassics;
select * from productlines;
-- created a cleaned table
CREATE TABLE productlines_cleaned AS SELECT DISTINCT productLine, textDescription FROM
    productlines;
    
SELECT 
    *
FROM
    productlines_cleaned;

-- trim the blank spaces
UPDATE productlines_cleaned 
SET 
    productLine = TRIM(productLine),
    textDescription = TRIM(textDescription);

-- where null value is present or not
SELECT 
    *
FROM
    productlines_cleaned
WHERE
    productLine IS NULL
        or  textDescription IS NULL;
