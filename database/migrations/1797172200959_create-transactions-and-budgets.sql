
-- Up Migration

CREATE TABLE transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    type VARCHAR(20) NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    category VARCHAR(100) NOT NULL,
    description TEXT,
    transaction_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_transactions_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT chk_transactions_type
        CHECK (type IN ('income', 'expense')),

    CONSTRAINT chk_transactions_amount
        CHECK (amount > 0)
);

CREATE TABLE budgets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    name VARCHAR(150) NOT NULL,
    budget_type VARCHAR(30) NOT NULL,
    category VARCHAR(100),
    target_amount NUMERIC(12,2) NOT NULL,
    period_type VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_budgets_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,

    CONSTRAINT chk_budgets_type
        CHECK (budget_type IN ('category_limit', 'income_target', 'savings_target')),

    CONSTRAINT chk_budgets_category
        CHECK (budget_type <> 'category_limit' OR category IS NOT NULL),

    CONSTRAINT chk_budgets_amount
        CHECK (target_amount > 0),

    CONSTRAINT chk_budgets_period
        CHECK (period_type IN ('weekly', 'monthly', 'yearly', 'custom')),

    CONSTRAINT chk_budgets_dates
        CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE INDEX idx_transactions_user_date
    ON transactions(user_id, transaction_date DESC);

CREATE INDEX idx_transactions_user_category
    ON transactions(user_id, category);

CREATE INDEX idx_budgets_user_period
    ON budgets(user_id, start_date, end_date);

-- Down Migration

DROP TABLE budgets;
DROP TABLE transactions;
