# LifeOS public beta deployment checklist

## Supabase
1. Create a Supabase project in a region appropriate for your users.
2. In SQL Editor run `supabase/migrations/202611030001_initial.sql` once, or apply through Supabase CLI.
3. Enable email authentication and **Confirm email** in Authentication settings. Configure SMTP for production deliverability.
4. Set Site URL to your deployed Vercel origin, and add the same origin to allowed redirect URLs.
5. Copy the Project URL and **publishable/anon key** (never the service-role key) into Vercel environment variables.

## Vercel
1. Import the private GitHub repository `philpil/Life-OS`.
2. Framework preset: Vite; build command `npm run build`; output directory `dist`.
3. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` to environment variables.
4. Deploy, then add the actual deployed origin to Supabase Auth redirect allowlist.
5. Configure a custom domain and HTTPS before inviting external testers.

## Public launch gates — NOT YET COMPLETE
- Existing Phase 1–5 modules still use localStorage and are **not yet migrated to per-user cloud storage**.
- Password reset completion UI, account deletion, verified email deliverability, rate limiting and abuse protection need implementing and testing.
- Add privacy notice, terms, support contact, retention/deletion process, backups and monitoring.
- Verify RLS using two distinct test accounts and ensure no cross-account data is accessible.
- Run automated unit, integration, accessibility and E2E tests; audit dependencies and error handling.
- Avoid real sensitive personal/health/financial data until security and privacy review is complete.

**Do not advertise this build as a secure public beta yet.**
