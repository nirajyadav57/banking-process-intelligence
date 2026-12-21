SELECT channel, COUNT(*) AS cases, AVG(processing_time) AS minutes,
       100.0*AVG(delayed) AS late_pct
FROM requests
WHERE month='February'
GROUP BY channel
HAVING AVG(processing_time)>30
ORDER BY minutes DESC;
