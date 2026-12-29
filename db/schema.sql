CREATE TABLE users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL CHECK (TRIM(first_name) <> ''),
    last_name VARCHAR(100) NOT NULL CHECK (TRIM(last_name) <> ''),
    email VARCHAR(255) NOT NULL UNIQUE CHECK (TRIM(email) <> ''),
    password_hash TEXT NOT NULL CHECK (TRIM(password_hash) <> ''),
    is_member BOOLEAN NOT NULL DEFAULT FALSE,
    is_admin BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT admin_requires_membership
        CHECK (NOT is_admin OR is_member)
);

CREATE TABLE messages (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(150) NOT NULL CHECK (TRIM(title) <> ''),
    content TEXT NOT NULL CHECK (TRIM(content) <> ''),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE
);
