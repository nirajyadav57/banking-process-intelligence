SELECT request_id, channel, complexity, processing_time
FROM requests
ORDER BY processing_time DESC, request_id
LIMIT 10;
