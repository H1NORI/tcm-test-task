SELECT p.url, COUNT(DISTINCT pv.user_id) AS users
FROM pv
JOIN p ON p.id = pv.page_id
WHERE pv.created_at >= '2025-09-15'
  AND pv.created_at < '2025-09-18'
  AND pv.country = 'UA'
GROUP BY pv.page_id
ORDER BY users DESC
LIMIT 5;

