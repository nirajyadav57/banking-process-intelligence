SELECT
    ROUND(AVG(delayed) * 100, 2) AS delay_rate,
    ROUND(AVG(repeat_review) * 100, 2) AS repeat_review_rate,
    ROUND((1 - AVG(delayed)) * 100, 2) AS on_time_rate
FROM requests;
