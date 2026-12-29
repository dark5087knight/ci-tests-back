-- Run manually against your development database. Never drops existing data.
CREATE TABLE IF NOT EXISTS tasks (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(200) NOT NULL CHECK (length(btrim(title)) > 0),
    description TEXT NOT NULL DEFAULT '' CHECK (length(description) <= 5000),
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'in_progress', 'completed')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


-- seed mock data

-- Adds samples only to an empty table. Existing tasks are preserved.
INSERT INTO tasks (title, description, status)
SELECT title, description, status FROM (VALUES
    ('Explore the API', 'Use curl to create a task and inspect the response headers.', 'completed'),
    ('Check database readiness', 'Compare liveness and readiness when PostgreSQL is unavailable.', 'in_progress'),
    ('Run a second backend', 'Give each process a different port and instance ID.', 'pending')
) AS samples(title, description, status)
WHERE NOT EXISTS (SELECT 1 FROM tasks);


