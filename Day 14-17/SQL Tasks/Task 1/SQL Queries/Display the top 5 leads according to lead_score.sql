-- 8. Display the top 5 leads according to lead_score
SELECT * 
FROM leads 
ORDER BY lead_score DESC 
LIMIT 5;