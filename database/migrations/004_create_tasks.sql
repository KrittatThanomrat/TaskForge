
-- Migration: Create tasks table

CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    project_id UUID NOT NULL,
    assignee_id UUID,

    title VARCHAR(200) NOT NULL,
    description TEXT,

    status VARCHAR(20) NOT NULL DEFAULT 'TODO',
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',

    due_date TIMESTAMPTZ,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT tasks_title_not_empty
        CHECK (length(trim(title)) > 0),

    CONSTRAINT tasks_status_check
        CHECK (status IN ('TODO', 'IN_PROGRESS', 'REVIEW', 'DONE')),

    CONSTRAINT tasks_priority_check
        CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'URGENT')),

    CONSTRAINT fk_tasks_project
        FOREIGN KEY (project_id)
        REFERENCES projects(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_tasks_assignee
        FOREIGN KEY (assignee_id)
        REFERENCES users(id)
        ON DELETE SET NULL
);

-- Index for retrieving tasks by project
CREATE INDEX idx_tasks_project_id
    ON tasks(project_id);

-- Index for retrieving tasks by assignee
CREATE INDEX idx_tasks_assignee_id
    ON tasks(assignee_id);

-- Index for filtering tasks by status
CREATE INDEX idx_tasks_status
    ON tasks(status);

-- Index for sorting tasks by deadline
CREATE INDEX idx_tasks_due_date
    ON tasks(due_date);
