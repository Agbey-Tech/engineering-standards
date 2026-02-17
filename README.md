# Software Development Steps — Template Repository

This repository contains reusable templates and checklists to speed up client projects built with Next.js, TypeScript and Supabase (default). Use these files as copy-paste-ready prompts for human or AI-driven workflows.

What you'll find

- `requirements/README.template.md` — Requirements drafting prompt and template
- `requirements/form.template.md` — Client-facing requirement form to collect details
- `docs/architecture.template.md` — Architecture doc prompt and outline
- `docs/schema.template.md` — Database schema design template & AI prompt
- `docs/api-design.template.md` — API design template and prompt
- `docs/structure.md` — Project structure and layer responsibilities
- `database/schema.template.sql` — SQL template for creating tables
- `database/schema.md` — Human-readable table descriptions
- `prompts/ui-prompt.template.md` — Complete UI prototype prompt for frontend AI
- `templates/project-todo.template.md` — Master TODO checklist for projects
- `templates/USAGE.md` — How to use these templates

Primary workflow (recommended)

1. Collect requirements: copy `requirements/form.template.md`, send to client, collect answers.
2. Generate finalized requirements: run the AI PROMPT in `requirements/README.template.md` with the filled form to produce `requirements/README.md`.
3. Produce architecture: run the AI PROMPT in `docs/architecture.template.md` using the finalized requirements to create `docs/architecture.md`.
4. Design schema: run the AI PROMPT in `docs/schema.template.md` to draft `docs/schema.md` and `database/schema.sql`.
5. Finalize API: run `docs/api-design.template.md` prompt to produce `docs/api.md` with DTOs and endpoints.
6. Frontend prototype: copy `prompts/ui-prompt.template.md`, paste the finalized requirements+schema, and request a UI scaffold with mock data.
7. Project TODO: copy `templates/project-todo.template.md` into the project and populate owners/dates.

Quick tips

- Replace `{{PLACEHOLDERS}}` in templates before sending to clients or AI.
- Keep the `requirements/README.md` authoritative — other docs should be generated from it.
- Use consistent response format for APIs: `{ success: boolean, data?: any, error?: string }`.

BY: [ZiglaCity](https://github.com/ZiglaCity)
