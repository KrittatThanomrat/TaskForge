
-- Migration: Create users table

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT users_username_length
        CHECK (char_length(username) >= 3),

    CONSTRAINT users_email_not_empty
        CHECK (length(trim(email)) > 0)
);

-- Prevent duplicate usernames (case-insensitive)
CREATE UNIQUE INDEX idx_users_username
    ON users (LOWER(username));

-- Prevent duplicate emails (case-insensitive)
CREATE UNIQUE INDEX idx_users_email
    ON users (LOWER(email));
