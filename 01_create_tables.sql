-- Replace your-bucket. Run one statement at a time.
CREATE DATABASE IF NOT EXISTS fisheries_db;

CREATE EXTERNAL TABLE fisheries_db.global_catch (
  `year` bigint, fishing_entity string, fishing_sector string, catch_type string,
  reporting_status string, gear_type string, end_use_type string,
  tonnes double, landed_value double
)
STORED AS PARQUET
LOCATION 's3://your-bucket/raw/global_catch/';

CREATE EXTERNAL TABLE fisheries_db.high_seas (
  area_name string, area_type string, `year` bigint, scientific_name string,
  common_name string, functional_group string, commercial_group string,
  fishing_entity string, fishing_sector string, catch_type string,
  reporting_status string, gear_type string, end_use_type string,
  tonnes double, landed_value double
)
STORED AS PARQUET
LOCATION 's3://your-bucket/raw/high_seas/';

CREATE EXTERNAL TABLE fisheries_db.eez (
  area_name string, area_type string, data_layer string, uncertainty_score double,
  `year` bigint, scientific_name string, common_name string, functional_group string,
  commercial_group string, fishing_entity string, fishing_sector string,
  catch_type string, reporting_status string, gear_type string, end_use_type string,
  tonnes double, landed_value double
)
STORED AS PARQUET
LOCATION 's3://your-bucket/raw/eez/';
