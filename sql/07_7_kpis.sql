SELECT
    COUNT(*) AS total_requests,
    ROUND(AVG(processing_time), 2) AS avg_processing_time,
    ROUND(AVG(waiting_time), 2) AS avg_waiting_time,
    MAX(processing_time) AS max_processing_time,
    MIN(processing_time) AS min_processing_time,
    SUM(delayed) AS total_delayed,
    SUM(repeat_review) AS total_repeated_reviews
FROM requests;
