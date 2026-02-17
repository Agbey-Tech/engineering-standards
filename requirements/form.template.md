# Project Requirements Form

> Please fill each section as fully as possible. If you don't know an answer, write "TBD" (To Be Determined) and we'll follow up.

## 0. Administrative

- Company / Organization name:
- Contact person (name, role, email, phone):
- Business address / HQ:
- Primary stakeholders & approvers (names + roles + contact):
- Project deadline (desired): YYYY-MM-DD
- Budget range (estimate): [currency & amount or range]

## 1. Business Goals & Problem

- What problem are you solving?
- Top 3 measurable success metrics (KPIs - Key Performance Indicators):
  1.
  2.
  3.

## 2. Users & Roles

- Primary user types (example: admin, vendor, customer, guest):
- For each user type, list permissions and main tasks:
  - Role A:
  - Role B:

## 3. Core Features (Must-haves)

- Feature 1 (short description)
- Feature 2
- Feature 3
  (Please number and describe in priority order)

## 4. Nice-to-haves (phase 2+)

- Optional feature A
- Optional feature B

## 5. Data & Migration

- Do you have existing data to migrate? (Y/N)
- Data types and formats (CSV, Excel, MySQL, etc.):
- Expected volume (rows, GB, growth rate):

## 6. Integrations & 3rd-party

- Payment providers (Stripe, Paystack, etc.):
- Email (SendGrid, Mailgun, SES):
- Analytics (Google Analytics, PostHog):
- Other (ERP, shipping, payment gateway):

## 7. Branding & Design

- Brand asset upload (logo, fonts, color hex):
- Preferred look / reference websites (URLs):
- Color palette preferences (primary, accent, neutral):
- Any accessibility or multilingual needs?

## 8. Legal / Compliance / Security

- Required compliance (GDPR, PCI-DSS, local law etc.):
- Authentication expectations (SSO, 2FA):
- Data residency constraints?

## 9. Performance & Scale

- Expected monthly active users:
- Peak concurrent users:
- Latency / SLA targets:

## 10. Deployment & Hosting

- Preferred hosting (Supabase, Vercel, AWS, other):
- Do you need us to provision infra? (Y/N)

## 11. Acceptance Criteria & Deliverables

- What constitutes project acceptance? (list checkpoints & tests)
- Required deliverables (source code, docs, tests, deploy scripts):

## 12. Timeline & Milestones

- Milestone 1 (Name, due date)
- Milestone 2
- Final delivery date:

## 13. Other

- Anything else we should know?

---

AI PROMPT (clean & expand):
"You are an expert business analyst. Given the filled form above, produce a clean, prioritized `requirements/README.md` with clarified assumptions, formatted acceptance criteria for each MVP feature, a short risk table, and any follow-up questions. Keep the output concise and actionable for engineers and designers."
