SELECT review_count, COUNT(*) AS cases, AVG(processing_time) AS minutes,
       AVG(waiting_time) AS initial_wait, 100.0*AVG(delayed) AS late_pct
FROM requests GROUP BY review_count ORDER BY review_count;
