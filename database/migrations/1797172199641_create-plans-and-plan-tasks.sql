
-- Up Migration

CREATE TABLE plans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    title VARCHAR(150) NOT NULL,
    period_type VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_plans_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT uq_plans_id_user UNIQUE (id, user_id),

    CONSTRAINT chk_plans_period
        CHECK (period_type IN ('daily', 'weekly', 'monthly')),

    CONSTRAINT chk_plans_dates
        CHECK (end_date >= start_date)
);

CREATE TABLE plan_tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    plan_id UUID NOT NULL,
    task_id UUID NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_plan_tasks_plan
        FOREIGN KEY (plan_id, user_id)
        REFERENCES plans(id, user_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_plan_tasks_task
        FOREIGN KEY (task_id, user_id)
        REFERENCES tasks(id, user_id)
        ON DELETE CASCADE,

    CONSTRAINT uq_plan_tasks
        UNIQUE (plan_id, task_id)
);

CREATE INDEX idx_plans_user_dates ON plans(user_id, start_date, end_date);
CREATE INDEX idx_plan_tasks_user_id ON plan_tasks(user_id);
CREATE INDEX idx_plan_tasks_task_id ON plan_tasks(task_id);

-- Down Migration

DROP TABLE plan_tasks;
DROP TABLE plans;
