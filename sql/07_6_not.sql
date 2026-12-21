SELECT request_id, complexity, processing_time
FROM requests
WHERE NOT complexity = 'Complex'
ORDER BY processing_time DESC, request_id
LIMIT 10;
