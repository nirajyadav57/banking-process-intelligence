SELECT complexity, COUNT(*) AS cases, 100.0*AVG(delayed) AS late_pct
FROM requests GROUP BY complexity HAVING AVG(delayed)>0.40;
