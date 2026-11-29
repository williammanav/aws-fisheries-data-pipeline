-- Unreported share of global catch by year
SELECT year,
       ROUND(SUM(tonnes) / 1e6, 2) AS million_tonnes,
       ROUND(100 * SUM(IF(reporting_status = 'Unreported', tonnes, 0)) / SUM(tonnes), 2) AS unreported_pct
FROM fisheries_db.global_catch
GROUP BY year
ORDER BY year;

-- Top 10 fishing entities in 2018
SELECT fishing_entity, ROUND(SUM(tonnes) / 1e6, 2) AS million_tonnes
FROM fisheries_db.global_catch
WHERE year = 2018
GROUP BY fishing_entity
ORDER BY SUM(tonnes) DESC
LIMIT 10;

-- Catch by area and fishing sector
SELECT area_name, fishing_sector, ROUND(SUM(tonnes)) AS total_tonnes
FROM fisheries_db.area_catch
GROUP BY area_name, fishing_sector
ORDER BY area_name, SUM(tonnes) DESC;
