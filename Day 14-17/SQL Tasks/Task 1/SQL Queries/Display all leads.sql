-- 3. Display all leads (including their source name)
SELECT 
    l.id,
    l.name,
    l.email,
    l.phone,
    l.company,
    s.name AS source,
    l.lead_score,
    l.status,
    l.created_at
FROM leads l
LEFT JOIN lead_sources s ON l.source_id = s.id;