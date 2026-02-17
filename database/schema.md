# Database Schema README (table descriptions)

This file should mirror `database/schema.sql` and describe each table and column in plain language.

## Table: users

- Purpose: Authentication accounts and basic user profile data.
- Columns:
  - `id` (UUID): primary key
  - `email`: unique login identifier
  - `name`: display name
  - `role`: application role
  - `created_at`, `updated_at`

## Table: projects

- Purpose: Project/workspace metadata owned by a user.
- Columns:
  - `id` (UUID): primary key
  - `owner_id` (UUID): FK -> `users(id)`
  - `name`, `slug`, `metadata` (jsonb)
  - timestamps

## How to keep this document in sync

- After updating `database/schema.sql`, copy the CREATE definitions into `database/schema.md` and add a plain-language explanation for each column, constraints, and indexes.
