-- 5. Display leads having a score greater than 70
SELECT * 
FROM leads 
WHERE lead_score > 70 
ORDER BY lead_score DESC;