SELECT r.request_id, r.complexity, r.channel, r.processing_time
FROM requests r
WHERE r.processing_time > (SELECT AVG(x.processing_time) FROM requests x
                            WHERE x.complexity=r.complexity)
ORDER BY r.processing_time DESC, r.request_id LIMIT 5;
