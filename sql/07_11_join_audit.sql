SELECT COUNT(*) AS cases, SUM(e.request_id IS NULL) AS unmatched,
       SUM(r.review_count != e.starts) AS review_errors,
       SUM(ABS(r.processing_time-e.minutes)>0.001) AS time_errors,
       SUM(r.delayed != (e.minutes>30)) AS flag_errors
FROM requests r LEFT JOIN (
  SELECT request_id, SUM(event='Review started') AS starts,
    (MAX(CASE WHEN event='Closed' THEN strftime('%s',time) END) -
     MIN(CASE WHEN event='Received' THEN strftime('%s',time) END))/60.0 AS minutes
  FROM events GROUP BY request_id
) e ON e.request_id=r.request_id;
