SELECT
    channel,
    COUNT(*) AS total_requests,
    ROUND(AVG(processing_time), 2) AS avg_processing_time,
    ROUND(AVG(waiting_time), 2) AS avg_waiting_time,
    ROUND(AVG(delayed) * 100, 2) AS delay_rate,
    ROUND(AVG(repeat_review) * 100, 2) AS repeat_review_rate
FROM requests
GROUP BY channel
ORDER BY channel;
