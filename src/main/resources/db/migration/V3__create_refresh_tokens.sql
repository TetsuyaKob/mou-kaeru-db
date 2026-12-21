CREATE TABLE refresh_tokens (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL,
    device_id UUID NOT NULL,
    token_hash TEXT NOT NULL UNIQUE,
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    rotated_to_token_id UUID,
    UNIQUE (user_id, device_id, id),
    FOREIGN KEY (user_id, device_id) REFERENCES devices (user_id, id),
    FOREIGN KEY (user_id, device_id, rotated_to_token_id)
        REFERENCES refresh_tokens (user_id, device_id, id),
    CHECK (rotated_to_token_id IS NULL OR rotated_to_token_id <> id)
);

CREATE INDEX ix_refresh_tokens_device
    ON refresh_tokens (user_id, device_id);
