# Bits Orchestra Sales CRM prototype

A Ukrainian-language sales pipeline prototype built with React, TypeScript and Vite.

## Run locally

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

## Supabase

Create a Supabase project, run `supabase/migrations/001_create_leads.sql`, then copy `.env.example` to `.env.local` and set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.

When these values are absent the app works in demo mode and stores edits in browser local storage. Do not put a service role key in the browser app. Configure authentication and team-scoped RLS before using real client data.

## Deployment

The app is a static Vite site. Import the repository into Vercel and keep the default build command `npm run build` and output directory `dist`. Add Supabase values as Vercel environment variables after creating the database.
