-- ============================================================
-- 02_null_range_check.sql
-- Purpose: Detect NULL values and out-of-range data
-- ============================================================

-- Check for NULLs in critical columns
SELECT
    SUM(CASE WHEN property_id IS NULL THEN 1 ELSE 0 END) AS null_property_id,
    SUM(CASE WHEN address    IS NULL THEN 1 ELSE 0 END) AS null_address,
    SUM(CASE WHEN price      IS NULL THEN 1 ELSE 0 END) AS null_price,
    SUM(CASE WHEN city       IS NULL THEN 1 ELSE 0 END) AS null_city
FROM properties;

-- Flag invalid price ranges (negative or unrealistic)
SELECT property_id, address, price
FROM properties
WHERE price <= 0 
   OR price > 100000000;   -- adjust threshold as needed

-- Flag invalid square footage
SELECT property_id, address, sqft
FROM properties
WHERE sqft <= 0 
   OR sqft IS NULL;
