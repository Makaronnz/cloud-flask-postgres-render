-- Run once against the Render database (VS Code, External Database URL).
-- The app also creates this table on startup if it is missing.
CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO tasks (title) VALUES
    ('Database initialized with schema.sql'),
    ('Deployed with GitHub Actions + GHCR + Render');

SELECT * FROM tasks;
