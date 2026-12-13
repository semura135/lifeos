
-- Up Migration

CREATE TABLE life_reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    period_type VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    achievements TEXT,
    challenges TEXT,
    gratitude TEXT,
    lessons_learned TEXT,
    next_period_focus TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_life_reviews_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT chk_life_reviews_period
        CHECK (period_type IN ('weekly', 'monthly')),

    CONSTRAINT chk_life_reviews_dates
        CHECK (end_date >= start_date),

    CONSTRAINT uq_life_reviews_period
        UNIQUE (user_id, period_type, start_date, end_date)
);

CREATE INDEX idx_life_reviews_user_date
    ON life_reviews(user_id, start_date DESC);

-- Down Migration

DROP TABLE life_reviews;
