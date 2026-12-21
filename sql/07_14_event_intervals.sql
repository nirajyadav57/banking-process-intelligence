WITH ordered AS (
  SELECT request_id, time, event,
         LEAD(time) OVER w AS next_time,
         LEAD(event) OVER w AS next_event
  FROM events
  WINDOW w AS (PARTITION BY request_id ORDER BY time)
)
SELECT request_id, time, event, next_event,
       CASE WHEN event='Received' THEN 'First wait'
            WHEN event='Review started' THEN 'In review'
            WHEN next_event='Review started' THEN 'Between reviews'
            ELSE 'Closing' END AS stage,
       (strftime('%s', next_time)-strftime('%s', time))/60.0 AS minutes
FROM ordered WHERE next_time IS NOT NULL ORDER BY request_id, time;
