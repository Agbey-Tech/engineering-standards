# Project Structure & Architecture Standards (Template)

This document defines the official project structure, layer responsibilities, and coding consistency rules for projects built with Next.js + TypeScript + Supabase.

## Purpose

- Clear separation of concerns
- Predictable code layout
- Easy onboarding

## Core Architecture Philosophy

Layered Service Architecture:

Routes (HTTP Layer)
↓
Validation + Auth + Role Guards
↓
Service Layer (Business Logic)
↓
Database Layer (Supabase Client)

## High-Level Folder Structure

```
src/
├ app/
├ lib/
│ ├ supabase/
│ ├ auth/
│ ├ middleware/
│ ├ validators/
│ ├ interceptors/
 │ ├ logger/
 │ └ utils/
├ services/
├ clients/
├ hooks/
├ stores/
├ types/
├ constants/
├ config/
└ docs/
```

## Layer Responsibilities (short)

- Routes: parse HTTP, validate, auth, call services, format response
- Services: business logic, DB access, transactions
- Clients: typed API callers for frontend
- Validators: shared Zod schemas

## Standards

- Services must be class-based
- Use Zod for validation shared frontend/backend
- Service returns plain data; routes format HTTP
- JSON response shape: `{ success: boolean, data?: any, error?: string }`

## Security & Auth

- `lib/auth/requireAuth.ts` and `requireRole.ts`

## Supabase clients

- `lib/supabase/server.ts`, `lib/supabase/client.ts`

## When adding a feature

1. Create Zod schemas
2. Implement Service method
3. Add Route
4. Add Client caller
5. Add Hook / Store usage
