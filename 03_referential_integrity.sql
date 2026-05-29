-- ============================================================
-- 03_referential_integrity.sql
-- Purpose: Check referential integrity between tables
-- ============================================================

-- Find properties with no matching region (orphan records)
SELECT p.property_id, p.region_id
FROM properties p
LEFT JOIN regions r 
    ON p.region_id = r.region_id
WHERE r.region_id IS NULL;

-- Find sales referencing non-existent properties
SELECT s.sale_id, s.property_id
FROM sales s
LEFT JOIN properties p 
    ON s.property_id = p.property_id
WHERE p.property_id IS NULL;

-- Count orphaned records
SELECT COUNT(*) AS orphan_sales
FROM sales s
LEFT JOIN properties p 
    ON s.property_id = p.property_id
WHERE p.property_id IS NULL;
