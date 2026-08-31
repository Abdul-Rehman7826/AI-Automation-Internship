INSERT INTO leads (name, email, phone, company, source_id, lead_score, status) VALUES
    ('Ahmad Khan', 'ahmad.khan@techflow.com', '+92 300 1234567', 'TechFlow Solutions', (SELECT id FROM lead_sources WHERE name = 'LinkedIn'), 85, 'Qualified'),
    ('Sara Ahmed', 'sara.ahmed@innovate.pk', '+92 321 9876543', 'Innovate PK', (SELECT id FROM lead_sources WHERE name = 'Website'), 60, 'Contacted'),
    ('Ali Raza', 'ali.raza@apexlogistics.com', '+92 333 4567890', 'Apex Logistics', (SELECT id FROM lead_sources WHERE name = 'Referral'), 95, 'Proposal Sent'),
    ('Fatima Noor', 'fatima.noor@greenleaf.io', '+92 301 2345678', 'GreenLeaf Digital', (SELECT id FROM lead_sources WHERE name = 'Facebook'), 40, 'New'),
    ('Bilal Sheikh', 'bilal.sheikh@sheikhenterprises.com', '+92 345 6789012', 'Sheikh Enterprises', (SELECT id FROM lead_sources WHERE name = 'WhatsApp'), 75, 'Qualified'),
    ('Zainab Tariq', 'zainab.t@cloudbridge.net', '+92 312 3456789', 'CloudBridge Corp', (SELECT id FROM lead_sources WHERE name = 'Google Ads'), 50, 'Contacted'),
    ('Usman Javed', 'usman.javed@nextgensoft.com', '+92 302 8765432', 'NextGen Software', (SELECT id FROM lead_sources WHERE name = 'LinkedIn'), 90, 'In Negotiation'),
    ('Ayesha Malik', 'ayesha.malik@urbanstyle.com', '+92 322 1122334', 'Urban Style Hub', (SELECT id FROM lead_sources WHERE name = 'Instagram'), 30, 'New'),
    ('Hamza Farooq', 'hamza.farooq@primebuilders.org', '+92 334 9988776', 'Prime Builders', (SELECT id FROM lead_sources WHERE name = 'Events / Webinars'), 65, 'Contacted'),
    ('Hina Qureshi', 'hina.qureshi@fintechpulse.io', '+92 315 5544332', 'FinTech Pulse', (SELECT id FROM lead_sources WHERE name = 'Email Campaign'), 80, 'Qualified');