# LifeOS — Phase 1

A responsive, local-first React + TypeScript prototype of LifeOS, the personal life management platform.

## Getting started

Requires Node.js 20+.

```bash
npm install
npm run dev
```

Open the Vite URL shown in the terminal. To build: `npm run build`.

## Implemented

- Dashboard with upcoming events and task summaries
- Calendar with dated events
- Tasks and shopping lists with completion tracking
- Contacts and birthday dates
- Document reference records (metadata, not uploaded files)
- Universal search across modules (Ctrl/Cmd + K)
- Light/dark mode and responsive navigation
- Local browser persistence and JSON backup import/export

## Limitations

**Prototype only.** No login, cloud sync, shared households, real push notifications or actual document uploads. Data is stored unencrypted in your browser's localStorage. Do not enter sensitive personal, financial or medical information. Banking, social and health integrations are future phases.

## Next steps

Add authentication, hosted database, household-level permissions, cloud sync, automated tests and real notification delivery before treating this as a production application.
