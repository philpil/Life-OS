# LifeOS

**Your life. One app.**

A responsive React + TypeScript + Vite **local-first prototype** exploring the LifeOS personal management platform.

## Run locally

Node.js 20+ required.

```bash
npm install
npm run dev
```

Build with `npm run build`.

## Features by development phase

| Phase | Implemented in this prototype | Not yet implemented |
| --- | --- | --- |
| 1 — Foundation | Dashboard, events calendar, tasks, shopping lists, people, document references, search, theme, JSON backups | Authentication, cloud sync, shared accounts, notifications |
| 2 — Money & Home | Manual income/expenses, budgets, savings target, category breakdown, household records, renewal dates | Bank sync, secure financial account connections, cash-flow forecasting |
| 3 — Food & Fitness | Food diary, calories/protein, activity and step logging, daily goals | Apple Health/Health Connect, recipes, meal planning, grocery linking |
| 4 — Connected Life | Dated memory timeline, On This Day, household profile records | Actual photo storage, social integrations, multi-user accounts, external calendar sync |
| 5 — Intelligence | Deterministic cross-module insights, goals and progress tracking | Conversational AI, automation engine, proactive push notifications |

The new modules are accessible from the desktop sidebar or mobile module selector.

## Important privacy warning

**This is not production-ready.** All information is stored in the browser's unencrypted `localStorage`, separately by module. Do not enter confidential, medical, financial or other sensitive real-world information. Data does not synchronise between devices. The household records are not authenticated accounts. Document records are metadata only. No bank, social, health or AI services are connected.

## Production roadmap / blockers

1. Move data into a secured backend with per-user access controls and audit logs.
2. Add authentication, household permissions, secure uploads, backup/export and sync.
3. Add automated tests, CI, accessibility and cross-browser QA.
4. Implement notifications and calendar synchronisation.
5. Integrate regulated Open Banking, health and photo services only with explicit consent and provider approval.
6. Add a permission-scoped server-side AI assistant with confirmation before writes.

## Architecture note

Current modules are independent local-first prototypes in `src/Phase2.tsx` through `src/Phase5.tsx`. This is an incremental UI and domain-model exploration, **not** a completed production implementation of all roadmap phases.

## Supabase foundation (in progress)

The app now has an authentication gate, a Supabase client, a per-user `records` table migration with RLS, and a cloud-records API wrapper. See [deployment instructions](docs/DEPLOYMENT.md).

**Not yet ready for public users:** Existing module data is still stored in browser localStorage and is not account-scoped. This can expose prior local data to a different person using the same browser. Do not deploy to the public or enter sensitive information until all modules use authenticated cloud records, cross-account isolation is tested, and the launch checklist is complete.
