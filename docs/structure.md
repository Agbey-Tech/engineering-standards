# Project Architecture & Structure Template

---

## 1. Purpose

This document defines the **standard architecture**, **folder structure**, and **layer responsibilities** for all projects built with:

- Next.js (App Router)
- TypeScript
- Supabase

### Goals

- Clear separation of concerns
- Predictable code layout
- Fast onboarding for new developers
- Safe feature scaling
- Consistent validation, auth, and error handling

---

## 2. Core Architecture

### Layered Service Architecture

```
Client → API Routes → Validation → Auth → Services → Database (Supabase)
```

### Rules of Interaction

- Frontend NEVER talks directly to database
- Routes NEVER contain business logic
- Services NEVER handle HTTP formatting
- Database access ONLY happens inside services (or repositories if added later)

---

## 3. High-Level Folder Structure

```
src/
├ app/                     # Next.js App Router (Pages + API Routes)

├ lib/
│ ├ supabase/              # Supabase clients (server, browser, admin)
│ ├ auth/                  # Auth + Role Guards
│ ├ middleware/            # Error handling wrappers
│ ├ validators/            # Zod schemas + validation helpers
│ ├ logger/                # Logging utilities
│ └ utils/                 # Shared helper functions

├ services/                # Business logic + DB interaction

├ repositories/ (optional) # If services become too large

├ clients/                 # Frontend API callers

├ hooks/                   # React hooks

├ stores/                  # Global state (Zustand / etc)

├ types/
│ ├ database.types.ts      # Generated from Supabase
│ ├ api.types.ts           # Request / Response DTOs
│ └ common.types.ts        # Shared interfaces / enums

├ constants/
├ config/
├ docs/
```

---

## 4. Layer Responsibilities

---

### 4.1 API Routes (HTTP Layer)

📍 `app/api/**/route.ts`

#### Responsibilities

- Parse request
- Call validation
- Call auth + role guards
- Call services
- Format response
- Use global error wrapper

#### Must NOT

- Query database
- Contain business logic
- Perform heavy transformations

#### Standard Flow

```
Route
 → validate()
 → requireAuth()
 → requireRole()
 → service.method()
 → return response
```

---

### 4.2 Service Layer (Business Logic)

📍 `services/`

#### Responsibilities

- Business rules
- Database queries
- Data transformation
- Transactions
- Multi-table operations

#### Must NOT

- Read NextRequest
- Return HTTP responses
- Format UI data

#### Service Pattern

Class-based preferred:

```
product.service.ts
order.service.ts
user.service.ts
```

---

### 4.3 Client Layer (Frontend API Access)

📍 `clients/`

#### Responsibilities

- Call API routes
- Send typed requests
- Handle client-side errors
- Attach auth tokens when needed

---

### 4.4 Validation Layer

📍 `lib/validators/`

- Use Zod schemas
- Share schemas between frontend + backend when possible

---

### 4.5 Auth Layer

📍 `lib/auth/`

Includes:

- requireAuth()
- requireRole()

---

### 4.6 Database Layer

📍 `lib/supabase/`

Contains:

```
server.ts
client.ts
admin.ts (optional)
```

---

## 5. Middleware & Infrastructure

---

### Error Handling

📍 `lib/middleware/withErrorHandling.ts`
Mandatory for all routes.

---

### Logging

📍 `lib/logger/`

Should support:

- info logs
- error logs
- audit logs (optional future)

---

## 6. Types System

---

### Database Types

```
types/database.types.ts
```

Generated from Supabase.
Never manually edit.

---

### API Types

```
types/api.types.ts
```

DTOs for request / response.

---

### Shared Types

```
types/common.types.ts
```

---

## 7. Consistency Rules (Critical)

---

### Rule 1 — Routes Never Touch Database

❌ Bad

```
route → supabase.from()
```

✅ Good

```
route → service → supabase.from()
```

---

### Rule 2 — Services Never Return HTTP Objects

Services return:

```
data
```

Routes decide response format.

---

### Rule 3 — Validation Happens Before Services

Always:

```
validate → auth → role → service
```

---

### Rule 4 — Standard JSON Response Shape

```
{
  success: boolean,
  data?: any,
  error?: string
}
```

---

## 8. Naming Conventions

---

### Files

```
product.service.ts
order.client.ts
create-order.schema.ts
require-auth.ts
```

---

### Classes

```
ProductService
OrderService
UserService
```

---

## 9. Feature Development Workflow

When building new features:

1. Create validation schema
2. Create service method
3. Create API route
4. Create client API caller
5. Create hook / store integration (if needed)

---

## 10. Security Enforcement Points

| Concern               | Layer   |
| --------------------- | ------- |
| Authentication        | Route   |
| Authorization (Roles) | Route   |
| Data Access Control   | Service |

---

## 11. Performance Guidelines

### Critical Paths

- Minimize joins
- Fetch only required columns
- Avoid unnecessary nested queries

### Heavy Data Pages

- Fetch relations only when needed
- Consider caching when appropriate

---

## 12. Scalability Ready

Architecture supports future addition of:

- Background jobs
- Webhooks
- Queues
- Multi-tenant logic
- Analytics pipelines

---

## 13. Core Engineering Philosophy

Priority order:

1. Simplicity
2. Performance
3. Flexibility
4. Avoid overengineering
