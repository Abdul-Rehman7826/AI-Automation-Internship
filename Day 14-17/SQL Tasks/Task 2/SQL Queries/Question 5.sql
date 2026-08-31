-- Question 5: How many leads came from each source?
SELECT 
    s.name AS source,
    COUNT(l.id) AS lead_count
FROM lead_sources s
LEFT JOIN leads l ON s.id = l.source_id
GROUP BY s.name
ORDER BY lead_count DESC;