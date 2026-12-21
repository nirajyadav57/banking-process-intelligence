SELECT request_id, channel, processing_time, review_count
FROM requests
WHERE processing_time > 60
OR review_count > 1
ORDER BY processing_time DESC, request_id
LIMIT 10;
