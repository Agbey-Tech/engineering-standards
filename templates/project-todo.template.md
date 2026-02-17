# Project TODO (master) — Template

Use this checklist to track progress for each project. Copy to the project root and update dates/owners.

## Phase 0 — Requirements & Planning

- [ ] Collect signed requirements form
- [ ] Create `requirements/README.md` (final)
- [ ] Finalize architecture (`docs/architecture.md`)
- [ ] Finalize DB schema (`docs/schema.md` + `database/schema.sql`)
- [ ] Finalize API design (`docs/api.md`)
- [ ] Finalize project strcuture (`docs/structure.md`)

## Phase 1 — MVP Backend

- [ ] Provision Supabase project (dev)
- [ ] Run `database/schema.sql`
- [ ] Implement core services:
  - [ ] Auth (signup/login)
  - [ ] Users endpoints
  - [ ] Products CRUD
  - [ ] Orders endpoints
- [ ] Write unit tests for services
- [ ] Setup CI (lint/test/build)

## Phase 2 — Frontend (UI prototype)

- [ ] Create UI scaffold (Next.js)
- [ ] Implement major pages with mock data
- [ ] Connect auth flows (mock)
- [ ] Integrate with backend (dev supabase)

## Phase 3 — Polishing & Launch

- [ ] E2E tests
- [ ] Performance optimizations
- [ ] Monitoring & alerts
- [ ] Backup & runbook
- [ ] Final deploy (staging → prod)

---

AI PROMPT (create project-specific TODO):
"You are a project manager. Using this template and the finalized `requirements/README.md`, generate a project-specific TODO with owners, estimated durations, and milestone due dates. Output as a markdown checklist and a short Gantt-style timeline."
