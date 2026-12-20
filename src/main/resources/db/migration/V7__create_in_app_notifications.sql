CREATE TABLE in_app_notifications (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users (id),
    notification_type TEXT NOT NULL,
    importance TEXT NOT NULL,
    content JSONB NOT NULL DEFAULT '{}'::JSONB,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (CURRENT_TIMESTAMP + INTERVAL '30 days')
);

CREATE INDEX ix_in_app_notifications_user_created_at
    ON in_app_notifications (user_id, created_at DESC);

CREATE INDEX ix_in_app_notifications_expiration
    ON in_app_notifications (expires_at);

COMMENT ON COLUMN in_app_notifications.content IS
    'Notification display data only; do not store home-return messages, location, or arrival plans.';
