SELECT 'global_catch' AS src, COUNT(*) AS row_count, ROUND(SUM(tonnes) / 1e6, 2) AS million_tonnes
FROM fisheries_db.global_catch
UNION ALL
SELECT 'high_seas', COUNT(*), ROUND(SUM(tonnes) / 1e6, 2) FROM fisheries_db.high_seas
UNION ALL
SELECT 'eez', COUNT(*), ROUND(SUM(tonnes) / 1e6, 2) FROM fisheries_db.eez;
