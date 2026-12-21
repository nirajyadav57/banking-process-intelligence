SELECT strftime('%Y-%m', received_time) AS period, channel,
       COUNT(*) AS cases, SUM(delayed) AS late,
       AVG(processing_time) AS minutes, AVG(waiting_time) AS initial_wait,
       100.0 * AVG(delayed) AS late_pct, 100.0 * AVG(repeat_review) AS repeat_pct
FROM requests
GROUP BY period, channel
ORDER BY period, channel;
