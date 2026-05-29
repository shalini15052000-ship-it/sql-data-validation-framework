# sql-data-validation-framework
-- ============================================================
-- 01_duplicate_check.sql
-- Purpose: Detect duplicate records using window functions
-- ============================================================

-- Find exact duplicate property records
SELECT *
FROM (
    SELECT 
        property_id,
        address,
        city,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY address, city, price 
            ORDER BY property_id
        ) AS row_num
    FROM properties
) AS ranked
WHERE row_num > 1;

-- Count total duplicates found
SELECT COUNT(*) AS total_duplicates
FROM (
    SELECT 
        property_id,
        ROW_NUMBER() OVER (
            PARTITION BY address, city, price 
            ORDER BY property_id
        ) AS row_num
    FROM properties
) AS ranked
WHERE row_num > 1;
