
-- Up Migration

CREATE TABLE habits (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    frequency VARCHAR(20) NOT NULL DEFAULT 'daily',
    schedule JSONB NOT NULL DEFAULT '{}'::jsonb,
    target_value NUMERIC(10,2),
    target_unit VARCHAR(50),
    reminder_time TIME,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_habits_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT uq_habits_id_user UNIQUE (id, user_id),

    CONSTRAINT chk_habits_frequency
        CHECK (frequency IN ('daily', 'weekly', 'custom')),

    CONSTRAINT chk_habits_status
        CHECK (status IN ('active', 'paused', 'archived')),

    CONSTRAINT chk_habits_target
        CHECK (target_value IS NULL OR target_value > 0)
);

CREATE TABLE habit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    habit_id UUID NOT NULL,
    completion_date DATE NOT NULL DEFAULT CURRENT_DATE,
    actual_value NUMERIC(10,2),
    note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_habit_logs_habit
        FOREIGN KEY (habit_id, user_id)
        REFERENCES habits(id, user_id)
        ON DELETE CASCADE,

    CONSTRAINT uq_habit_logs_date
        UNIQUE (habit_id, completion_date),

    CONSTRAINT chk_habit_logs_actual_value
        CHECK (actual_value IS NULL OR actual_value >= 0)
);

CREATE INDEX idx_habits_user_id ON habits(user_id);
CREATE INDEX idx_habit_logs_user_date ON habit_logs(user_id, completion_date DESC);
CREATE INDEX idx_habit_logs_habit_date ON habit_logs(habit_id, completion_date DESC);

-- Down Migration

DROP TABLE habit_logs;
DROP TABLE habits;
