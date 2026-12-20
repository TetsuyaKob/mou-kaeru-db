CREATE TABLE devices (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users (id),
    is_current BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    logged_out_at TIMESTAMPTZ,
    UNIQUE (user_id, id)
);

CREATE UNIQUE INDEX uq_devices_current_per_user
    ON devices (user_id)
    WHERE is_current;
