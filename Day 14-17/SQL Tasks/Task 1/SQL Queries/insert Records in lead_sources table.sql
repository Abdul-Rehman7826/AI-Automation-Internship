INSERT INTO lead_sources (name, description) VALUES
    ('Facebook', 'Leads generated from Facebook campaigns and page inquiries'),
    ('WhatsApp', 'Direct outreach and incoming WhatsApp chat inquiries'),
    ('Instagram', 'Direct messages and Instagram ad campaigns'),
    ('LinkedIn', 'Outreach, InMail, and LinkedIn sponsored content'),
    ('Website', 'Direct organic traffic, web forms, and landing pages'),
    ('Referral', 'Word of mouth and partner/customer referrals'),
    ('Email Campaign', 'Newsletter signups and cold email outreach'),
    ('Google Ads', 'Paid search and display network ads'),
    ('Events / Webinars', 'Conference attendees and online event registrations')
ON CONFLICT (name) DO NOTHING;