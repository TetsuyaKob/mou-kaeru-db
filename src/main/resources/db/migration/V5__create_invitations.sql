CREATE TABLE invitations (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users (id),
    token_hash TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (CURRENT_TIMESTAMP + INTERVAL '24 hours'),
    accepted_at TIMESTAMPTZ,
    accepted_by_line_user_id TEXT
);

CREATE INDEX ix_invitations_user_expires_at
    ON invitations (user_id, expires_at);
