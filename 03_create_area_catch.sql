-- Replace your-bucket. The target folder must be empty or absent.
CREATE TABLE fisheries_db.area_catch
WITH (format = 'PARQUET', external_location = 's3://your-bucket/curated/area_catch/') AS
SELECT area_name, area_type, year, scientific_name, common_name, functional_group,
       commercial_group, fishing_entity, fishing_sector, catch_type,
       reporting_status, gear_type, end_use_type, tonnes, landed_value
FROM fisheries_db.eez
UNION ALL
SELECT area_name, area_type, year, scientific_name, common_name, functional_group,
       commercial_group, fishing_entity, fishing_sector, catch_type,
       reporting_status, gear_type, end_use_type, tonnes, landed_value
FROM fisheries_db.high_seas;

-- Check: expected 53769
SELECT COUNT(*) FROM fisheries_db.area_catch;
