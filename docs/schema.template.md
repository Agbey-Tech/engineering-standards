# Database Schema Design Template

This template guides deep, flexible table & relationship design based on requirements.

## Purpose

- Short description of the data model and guiding principles (simplicity, auditability, extensibility).

## Entities (high-level)

- Entity: Description, primary attributes, cardinality notes

## Proposed Tables

For each table, provide:

- Table name: `{{table_name}}`
- Purpose: short
- Columns:
  - `id` (UUID) — primary key
  - `created_at` TIMESTAMP WITH TIME ZONE DEFAULT now()
  - `updated_at` TIMESTAMP WITH TIME ZONE
  - other columns with types, nullable, unique constraints
- Indexes: list
- Relationships: foreign keys and cardinality
- Notes: soft deletes, audit, scaling

## Relationship Diagram (text)

- List relations in plain text and example queries

## Indexing Strategy

- Which columns require indexes and why

## Migration Notes

- Backward compatible changes, feature flags for migrations

AI PROMPT (generate schema draft):
"Using the `requirements/README.md`, propose a normalized database schema: list tables, columns with types, relations, indexes and justification. Output a `database/schema.md` (table-by-table explanation) and `database/schema.sql` (Postgres SQL create scripts). Use UUID primary keys and timestamp columns. Keep RLS omitted for now."
