SELECT CASE WHEN processing_time <= 30 THEN '1. On time'
            WHEN processing_time <= 45 THEN '2. Over 30 through 45'
            ELSE '3. Over 45' END AS duration_band,
       COUNT(*) AS cases, 100.0*COUNT(*)/(SELECT COUNT(*) FROM requests) AS pct
FROM requests GROUP BY duration_band ORDER BY duration_band;
