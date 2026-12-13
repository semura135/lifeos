-- Up Migration

CREATE TABLE visions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_visions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT uq_visions_id_user
        UNIQUE (id, user_id)
);

CREATE TABLE attachments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    vision_id UUID NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path TEXT NOT NULL,
    mime_type VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_attachments_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_attachments_vision
        FOREIGN KEY (vision_id, user_id)
        REFERENCES visions(id, user_id)
        ON DELETE CASCADE
);

CREATE TABLE goals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    vision_id UUID,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'not_started',
    start_date DATE,
    target_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_goals_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_goals_vision
        FOREIGN KEY (vision_id, user_id)
        REFERENCES visions(id, user_id)
        ON DELETE SET NULL (vision_id),

    CONSTRAINT uq_goals_id_user
        UNIQUE (id, user_id),

    CONSTRAINT chk_goals_status
        CHECK (status IN ('not_started', 'in_progress', 'completed', 'paused', 'cancelled')),

    CONSTRAINT chk_goals_dates
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);

CREATE TABLE milestones (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    goal_id UUID NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'not_started',
    due_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_milestones_goal
        FOREIGN KEY (goal_id, user_id)
        REFERENCES goals(id, user_id)
        ON DELETE CASCADE,

    CONSTRAINT chk_milestones_status
        CHECK (status IN ('not_started', 'in_progress', 'completed', 'paused', 'cancelled')),

    CONSTRAINT uq_milestones_id_user
        UNIQUE (id, user_id)
);

CREATE INDEX idx_visions_user_id ON visions(user_id);

CREATE INDEX idx_attachments_vision_user
    ON attachments(vision_id, user_id);

CREATE INDEX idx_goals_user_id ON goals(user_id);

CREATE INDEX idx_goals_vision_user
    ON goals(vision_id, user_id);

CREATE INDEX idx_milestones_goal_user
    ON milestones(goal_id, user_id);

CREATE INDEX idx_attachments_user_id
    ON attachments(user_id);

-- Down Migration

DROP TABLE milestones;
DROP TABLE goals;
DROP TABLE attachments;
DROP TABLE visions;