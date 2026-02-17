# Architecture Overview Template

Use this to produce a clear architecture document from finalized requirements. Replace placeholders and ask follow-ups.

## System Overview

- Short mission statement
- Key constraints from requirements

## High-level Components

- Frontend: Next.js (App Router) + TypeScript
- Backend: Serverless API routes connecting to Supabase
- Database: Postgres (Supabase)
- Optional: Background jobs, storage, CDN

## Component Responsibilities

- Frontend: UI, client-side validation, calls client APIs
- API Routes: auth checks, validation, call services
- Services: business logic, transactions, DB access
- DB: relational schema, indexes, relations

## Data Flow

Describe main flows (e.g., user signup, create order, admin reporting). For each flow include sequence steps and involved components.

## Tech Stack Decisions & Rationale

- Why Next.js + TypeScript
- Why Supabase/Postgres
- Deployment recommendations

## Scalability & Performance

- Caching, job queues, read replicas, CDN

## Security & Auth

- Auth flow (Supabase Auth/JWT)
- Role-based access points
- Notes on RLS, encryption, secret management

## Observability & Operations

- Logging, metrics, error reporting, backups

## Infra & Deployment

- Environments, CI/CD, required cloud resources

AI PROMPT (expand):
"Using the finalized `requirements/README.md`, produce a detailed `docs/architecture.md` describing components, data flows, security, scalability, deployment steps, and a diagram description. Use the stack: Next.js, TypeScript, Supabase. If requirements omit guidance, propose a well-reasoned default and list alternatives."
