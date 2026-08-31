-- Question 2: How many leads are New, Contacted, Qualified, Converted, Lost?
-- Option A: Grouped list showing counts per status
SELECT 
    status, 
    COUNT(*) AS lead_count
FROM leads
GROUP BY status;