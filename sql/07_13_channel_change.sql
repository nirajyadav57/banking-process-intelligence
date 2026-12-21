WITH rates AS (
  SELECT month, channel, COUNT(*) AS cases, SUM(delayed) AS late,
         100.0*AVG(delayed) AS late_pct, 100.0*AVG(repeat_review) AS repeat_pct
  FROM requests GROUP BY month, channel
)
SELECT f.channel, f.late-j.late AS extra_late,
       f.late_pct-j.late_pct AS late_change_pp,
       f.repeat_pct-j.repeat_pct AS repeat_change_pp
FROM rates f JOIN rates j ON f.channel=j.channel
WHERE f.month='February' AND j.month='January' ORDER BY f.channel;
