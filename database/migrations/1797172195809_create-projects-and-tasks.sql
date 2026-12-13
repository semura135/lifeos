
-- Up Migration

CREATE TABLE projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    goal_id UUID,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'not_started',
    start_date DATE,
    target_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_projects_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT fk_projects_goal
        FOREIGN KEY (goal_id, user_id)
        REFERENCES goals(id, user_id)
        ON DELETE SET NULL (goal_id),

    CONSTRAINT uq_projects_id_user UNIQUE (id, user_id),

    CONSTRAINT chk_projects_status
        CHECK (status IN ('not_started', 'in_progress', 'completed', 'paused', 'cancelled')),

    CONSTRAINT chk_projects_dates
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);


CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    project_id UUID,
    milestone_id UUID,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    status VARCHAR(30) NOT NULL DEFAULT 'pending',
    due_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_tasks_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT fk_tasks_project
        FOREIGN KEY (project_id, user_id)
        REFERENCES projects(id, user_id)
        ON DELETE SET NULL (project_id),

    CONSTRAINT fk_tasks_milestone
        FOREIGN KEY (milestone_id, user_id)
        REFERENCES milestones(id, user_id)
        ON DELETE CASCADE,

    CONSTRAINT uq_tasks_id_user UNIQUE (id, user_id),

    CONSTRAINT chk_tasks_priority
        CHECK (priority IN ('low', 'medium', 'high', 'urgent')),

    CONSTRAINT chk_tasks_status
        CHECK (status IN ('pending', 'in_progress', 'completed', 'cancelled'))
);


CREATE INDEX idx_projects_user_id ON projects(user_id);
CREATE INDEX idx_projects_goal_user ON projects(goal_id, user_id);
CREATE INDEX idx_tasks_user_id ON tasks(user_id);
CREATE INDEX idx_tasks_project_user ON tasks(project_id, user_id);
CREATE INDEX idx_tasks_milestone_user ON tasks(milestone_id, user_id);
CREATE INDEX idx_tasks_due_date ON tasks(user_id, due_date);

-- Down Migration

DROP TABLE tasks;
DROP TABLE projects;
