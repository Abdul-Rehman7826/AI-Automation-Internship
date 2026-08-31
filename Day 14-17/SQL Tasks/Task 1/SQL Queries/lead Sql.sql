-- 1. Create the lead_sources lookup table
CREATE TABLE lead_sources (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- 2. Create the leads table with foreign key reference
CREATE TABLE leads (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(30),
    company VARCHAR(150),
    source_id INTEGER REFERENCES lead_sources(id) ON DELETE SET NULL,
    lead_score INTEGER DEFAULT 0 CHECK (lead_score >= 0),
    status VARCHAR(50) DEFAULT 'New',
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);