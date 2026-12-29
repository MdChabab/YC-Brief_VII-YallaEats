# Yalla Eats — Restaurant & Menu Database

A PostgreSQL database project developed as part of my Backend Development learning journey at YouCode.

The goal is to design, create, populate, and query a relational database for **Yalla Eats**, a fictional food delivery startup where customers choose a restaurant and compose their orders from its menu.

---

## Project Objectives

- Understand relational database modeling and ERDs.
- Design tables with appropriate data types and constraints.
- Set up and manage PostgreSQL using Docker.
- Practice SQL fundamentals and CRUD operations.
- Retrieve, filter, sort, and aggregate data.
- Understand table relationships and SQL JOINs.

## Technologies

- **PostgreSQL 16** — Relational database management system.
- **Docker & Docker Compose** — Database containerization.
- **psql** — PostgreSQL command-line interface.
- **VS Code** — SQL development environment.

## Project Structure

```text
yalla-eats/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── crud.sql
│   ├── queries.sql
│   └── jointures.sql
│
├── docker-compose.yml
└── README.md
└── .gitignore
└── Yalla_Eats_ERD.gif
```

## Database Structure

The initial database consists of two relational tables:

- **restaurants** — Stores restaurant information, including name, cuisine type, and operating status.
- **plats** — Stores dishes, including their names, categories, prices, preparation times, order counts, and creation dates.

Each dish belongs to one restaurant through a foreign key.

The database uses primary keys, foreign keys, and appropriate constraints to maintain data integrity.

## Setup & Installation

### 1. Prerequisites

Make sure you have installed:

- Docker Desktop
- Visual Studio Code

### 2. Start PostgreSQL

Open the project folder in VS Code and launch the integrated terminal.

Start the PostgreSQL container:

```bash
docker compose up -d
```

Check the container status:

```bash
docker compose ps
```

### 3. Connect to PostgreSQL

Connect to the database using `psql` inside the running container:

```bash
docker compose exec postgres psql -U yalla_user -d yalla_eats
```

Replace the service name, username, or database name if your Docker Compose configuration uses different values.

### 4. Execute SQL Files

Execute the SQL scripts from the project terminal:

The schema and sample data are loaded automatically when PostgreSQL initializes an empty database volume. The scripts run in this order:

1. `schema.sql`
2. `seed.sql`

To run the remaining scripts manually from the project root:

**Perform CRUD operations:**

```bash
docker compose exec -T postgres psql -U yalla_user -d yalla_eats < database/crud.sql
```

**Execute SQL queries:**

```bash
docker compose exec -T postgres psql -U yalla_user -d yalla_eats < database/queries.sql
```

**Execute JOIN queries:**

```bash
docker compose exec -T postgres psql -U yalla_user -d yalla_eats < database/jointures.sql
```

## Project Tasks

| Stage | Description | Deliverable |
|---|---|---|
| 1. Database Modeling | Design ERD, create database and tables, define constraints. | `schema.sql` |
| 2. Data Seeding | Insert restaurants and dishes with varied attributes. | `seed.sql` |
| 3. CRUD Operations | Practice INSERT, UPDATE, and DELETE. | `crud.sql` |
| 4. Data Exploration | Practice SELECT, WHERE, ORDER BY, LIMIT, aggregate functions, GROUP BY, and HAVING. | `queries.sql` |
| 5. JOINs & Advanced Modeling | Combine tables, aggregate related data, and propose an alternative ERD. | `bonus_jointures.sql` |

## SQL Conventions

- SQL keywords must be written in **UPPERCASE**.
- Table and column names must follow **snake_case**.
- Every query must have a descriptive SQL comment.
- UPDATE and DELETE operations must be preceded by a SELECT verification.
- Use appropriate constraints to maintain data integrity.

## Docker Management

Useful commands:

| Command | Description |
|---|---|
| `docker compose up -d` | Start the containers. |
| `docker compose ps` | Check container status. |
| `docker compose logs postgres` | View PostgreSQL logs. |
| `docker compose stop` | Stop the containers. |
| `docker compose start` | Restart stopped containers. |
| `docker compose down` | Remove containers without deleting persistent database volumes. |

**Note:** Avoid `docker compose down -v` unless you intentionally want to delete the persistent database volumes and all stored database data.