# TaskForge
### Full-Stack Project & Task Management Platform

TaskForge is a project and task management platform designed to help individuals and teams organize projects, manage tasks, collaborate with team members, and track work progress in one centralized system.

The project is being developed as a full-stack application with a focus on practical software engineering principles, relational database design, RESTful API development, containerization, and maintainable system architecture.

---

## Project Purpose

The purpose of TaskForge is to provide a centralized workspace where users can manage projects and coordinate tasks efficiently.

Many teams need a structured way to organize responsibilities, monitor task progress, and collaborate on shared projects. TaskForge aims to address these challenges through a simple and extensible management platform.

### Key Objectives

- Centralize project and task management.
- Organize team members and project permissions.
- Track task status, priority, and deadlines.
- Maintain structured relationships between users, projects, and tasks.
- Apply practical full-stack development and database engineering concepts.
- Build a maintainable and containerized application.

---

## Core Features

The following features represent the planned application scope.

| Feature | Description |
|---|---|
| User Management | Manage user accounts and authentication. |
| Project Management | Create, organize, and manage projects. |
| Team Collaboration | Add members and manage project roles. |
| Task Management | Create, assign, and manage tasks. |
| Task Tracking | Monitor task status, priority, and deadlines. |
| Access Control | Manage project ownership and member permissions. |

---

## How It Works

TaskForge is designed around four primary data entities:

1. **Users** — Store user accounts and authentication information.
2. **Projects** — Represent projects owned by users.
3. **Project Members** — Manage user participation and roles within projects.
4. **Tasks** — Store work items associated with projects and assigned users.

### System Workflow

1. A user creates an account.
2. The user creates a project.
3. The project owner adds team members.
4. Tasks are created and assigned to members.
5. Team members update task status and progress.
6. Users can organize and track work within their projects.

---

## Database Design

TaskForge currently uses PostgreSQL as its relational database.

### Database Tables

| Table | Responsibility |
|---|---|
| `users` | User accounts and authentication data |
| `projects` | Project information and ownership |
| `project_members` | Project membership and roles |
| `tasks` | Task information, assignments, and progress |
| `schema_migrations` | Database migration history |

### Database Engineering

The database schema includes:

- UUID primary keys.
- Foreign key constraints.
- Unique constraints for usernames and emails.
- Case-insensitive uniqueness for usernames and emails.
- Check constraints for task status, priority, and project data.
- Indexes for frequently queried columns.
- Automatic `updated_at` timestamps using PostgreSQL triggers.
- Migration history tracking.

---

## Technology Stack

### Frontend
- Vue.js
- Quasar Framework

### Backend
- Node.js
- Express.js

### Database
- PostgreSQL

### DevOps & Tools
- Docker
- Docker Compose
- Git
- GitHub

*Technologies listed above represent the project's intended technology stack. Components are being implemented incrementally.*

---

## Getting Started

### Prerequisites

Make sure you have installed:

- Docker Desktop
- Docker Compose
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/KrittatThanomrat/TaskForge.git
cd TaskForge
```

### 2. Configure Environment Variables

Create a `.env` file in the project root directory.

```env
POSTGRES_DB=taskforge
POSTGRES_USER=taskforge_user
POSTGRES_PASSWORD=your_secure_password
POSTGRES_PORT=5432
```

Replace `your_secure_password` with a strong password.

**Important:** Never commit your `.env` file or expose database credentials.

### 3. Start PostgreSQL

```bash
docker compose up -d
```

### 4. Check Container Status

```bash
docker compose ps
```

Wait until the database container reports a healthy status.

### 5. Connect to PostgreSQL

```bash
docker compose exec database psql -U taskforge_user -d taskforge
```

### 6. Apply Database Migrations

For a fresh database, execute the SQL migration files in numerical order.

```bash
docker compose exec -T database psql -v ON_ERROR_STOP=1 -U taskforge_user -d taskforge -f /migrations/001_create_users.sql
```

Repeat the command for migrations `002` through `006` in order.

Do not reapply migrations that have already been executed.

---

## Project Structure

```text
TaskForge/
├── backend/
├── database/
│   ├── migrations/
│   │   ├── 001_create_users.sql
│   │   ├── 002_create_projects.sql
│   │   ├── 003_create_project_members.sql
│   │   ├── 004_create_tasks.sql
│   │   ├── 005_add_updated_at_trigger.sql
│   │   └── 006_create_schema_migrations.sql
│   └── seeds/
├── docs/
├── frontend/
├── .gitignore
├── docker-compose.yml
└── README.md
```

---

## Benefits

TaskForge is intended to provide:

- **Better Organization:** Keep projects and tasks in one centralized workspace.
- **Improved Collaboration:** Structure team membership and responsibilities.
- **Progress Visibility:** Track task status, priority, and deadlines.
- **Data Integrity:** Use relational constraints to maintain consistent data.
- **Maintainability:** Organize the application into separate frontend, backend, and database components.
- **Deployment Consistency:** Use Docker to provide a reproducible development environment.

---

## Development Status

<details>
<summary>Current implementation progress</summary>

- [x] Initial repository setup
- [x] Docker Compose PostgreSQL service
- [x] User database schema
- [x] Project database schema
- [x] Project membership database schema
- [x] Task database schema
- [x] Automatic `updated_at` triggers
- [x] Database migration tracking table
- [ ] Migration execution automation
- [ ] Database seed data
- [ ] Backend REST API
- [ ] User authentication and authorization
- [ ] Frontend application
- [ ] Frontend and backend integration
- [ ] Automated testing
- [ ] Full-stack Docker deployment

</details>

TaskForge is actively under development. Features and architecture may evolve as development progresses.

---

## Author

**Krit**

Computer Science Student  
Maejo University (MJU)

GitHub: [KrittatThanomrat](https://github.com/KrittatThanomrat)

---

*Built as a practical full-stack software engineering portfolio project.*