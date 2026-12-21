SELECT request_id, channel, processing_time
FROM requests
WHERE processing_time > 30
ORDER BY request_id
LIMIT 10;
