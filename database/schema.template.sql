-- Database schema SQL template (Postgres / Supabase compatible)
-- Replace {{TABLES}} placeholders with generated table SQL from schema template
-- NOTE: This template uses UUIDs, created_at, updated_at conventions.

-- Enable uuid-ossp if not available (Supabase may provide gen_random_uuid)
-- Uncomment if needed:
-- CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Example table template (copy for each table and adapt):
CREATE TABLE IF NOT EXISTS public.users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email text NOT NULL UNIQUE,
  name text,
  role text DEFAULT 'user',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz
);

-- Example relation table
CREATE TABLE IF NOT EXISTS public.projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id uuid REFERENCES public.users(id) ON DELETE CASCADE,
  name text NOT NULL,
  slug text UNIQUE,
  metadata jsonb,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz
);

-- Add indexes examples
CREATE INDEX IF NOT EXISTS projects_owner_id_idx ON public.projects(owner_id);

-- Replace above with generated tables for the project.
