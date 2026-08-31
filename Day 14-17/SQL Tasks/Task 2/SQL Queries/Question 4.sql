-- Question 4: Which lead has the highest score?
SELECT *
FROM leads
ORDER BY lead_score DESC
LIMIT 1;