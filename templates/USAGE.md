# Template Usage Guide

How to use these templates:

1. Fill `requirements/README.template.md` with client answers (or paste raw client notes).
2. Run an AI with the provided AI PROMPT in that file to generate a finalized `requirements/README.md`.
3. Use the `AI PROMPT` in `docs/schema.template.md` to generate a first-pass schema, then refine.
4. Use `docs/architecture.template.md` and `docs/api-design.template.md` prompts to produce `docs/architecture.md` and `docs/api.md`.
5. After schema finalization, copy SQL into `database/schema.template.sql` and save as `database/schema.sql`.
6. Use `prompts/ui-prompt.template.md` to generate a frontend prototype using mock data.

Notes:

- Replace `{{PLACEHOLDERS}}` with project-specific values before sending to an AI.
- Each template includes an 'AI PROMPT' section you can copy exactly.
