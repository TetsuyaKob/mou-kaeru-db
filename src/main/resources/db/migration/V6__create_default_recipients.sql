CREATE TABLE default_recipients (
    user_id UUID NOT NULL,
    recipient_id UUID NOT NULL,
    position INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, recipient_id),
    UNIQUE (user_id, position),
    CHECK (position >= 0),
    FOREIGN KEY (user_id, recipient_id) REFERENCES recipients (user_id, id)
);
