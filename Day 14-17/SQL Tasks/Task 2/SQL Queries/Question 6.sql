-- Question 6: Display all leads with a score between 50 and 80, sorted from highest to lowest.
SELECT *
FROM leads
WHERE lead_score BETWEEN 50 AND 80
ORDER BY lead_score DESC;