# API Design Template

Use this to design typed APIs aligned with the requirements and schema.

## API Principles

- Consistent resource-based endpoints
- Standard JSON response: `{ success, data, error }`
- Versioning: `/api/v1/...`

## Auth & Authorization

- Auth mechanism: Supabase Auth (JWT)
- Route-level guards: requireAuth(), requireRole()

## Endpoint List (MVP)

- POST `/api/v1/auth/signup` — body: `{ email, password }` — response: `user` + token
- POST `/api/v1/auth/login` — body: `{ email, password }`
- GET `/api/v1/projects` — list projects for user
- POST `/api/v1/projects` — create project

## Phase 2 Endpoints

- Admin reporting endpoints
- Webhooks, background job triggers

## Types & DTOs

- `CreateProjectDto`, `ProjectResponse`, `UserResponse` — define fields & examples

## Error Handling

- Use consistent error codes and messages

AI PROMPT (generate full API):
"Given `requirements/README.md` and `database/schema.md`, generate `docs/api.md` with a full endpoint list (MVP + phases), request/response DTOs (TypeScript types), route auth requirements, sample curl requests, and example mock responses. Use Next.js API routes and follow the JSON response standard."
