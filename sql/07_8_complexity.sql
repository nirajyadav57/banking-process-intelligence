SELECT complexity, COUNT(*) AS cases, SUM(delayed) AS late,
       AVG(processing_time) AS minutes, 100.0*AVG(delayed) AS late_pct
FROM requests GROUP BY complexity ORDER BY late_pct DESC;
