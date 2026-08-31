-- Question 3: What is the average lead score?
SELECT ROUND(AVG(lead_score), 2) AS average_lead_score
FROM leads;