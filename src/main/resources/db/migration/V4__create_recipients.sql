CREATE TABLE recipients (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users (id),
    line_user_id TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (user_id, id),
    UNIQUE (user_id, line_user_id)
);
