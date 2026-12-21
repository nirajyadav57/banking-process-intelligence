SELECT request_id, channel, complexity, processing_time
FROM requests
WHERE channel = 'Online'
AND processing_time > 50
ORDER BY processing_time DESC, request_id
LIMIT 10;
