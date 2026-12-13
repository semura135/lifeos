
-- Up Migration

CREATE TABLE journal_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    title VARCHAR(200),
    content TEXT NOT NULL,
    mood VARCHAR(50),
    entry_type VARCHAR(20) NOT NULL DEFAULT 'general',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_journal_entries_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT chk_journal_entry_type
        CHECK (entry_type IN ('general', 'morning', 'evening'))
);

CREATE TABLE faith_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    title VARCHAR(200),
    content TEXT NOT NULL,
    entry_type VARCHAR(30) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_faith_entries_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT chk_faith_entry_type
        CHECK (entry_type IN ('prayer', 'intention', 'manifestation', 'gratitude'))
);

CREATE INDEX idx_journal_entries_user_created
    ON journal_entries(user_id, created_at DESC);

CREATE INDEX idx_faith_entries_user_created
    ON faith_entries(user_id, created_at DESC);

-- Down Migration

DROP TABLE faith_entries;
DROP TABLE journal_entries;
