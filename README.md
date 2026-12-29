# Project Niyam

A mobile-first daily planner PWA. It supports daily tasks, time-slot editing/rescheduling, one-tap completion, a 7-day progress view, local fallback storage, and optional Supabase cloud sync.

## Files
- `index.html` — complete app
- `config.js` — Supabase public client configuration (fill this in)
- `supabase-setup.sql` — database table + row-level security policies
- `manifest.webmanifest`, `sw.js`, `icon.svg` — installable PWA shell

## 1. Create the cloud database (free tier)
1. Create a Supabase account and a new project.
2. Open **SQL Editor** → **New query**.
3. Paste all of `supabase-setup.sql` and run it.
4. Open **Project Settings → API** (or API Keys).
5. Copy the Project URL and the `anon` / publishable public key.

## 2. Configure the app
Open `config.js` and replace:
- `YOUR_SUPABASE_PROJECT_URL`
- `YOUR_SUPABASE_ANON_PUBLIC_KEY`

Do not use or paste the `service_role` secret key. The app uses authenticated sessions and row-level security.

In Supabase **Authentication → URL Configuration**, add your deployed GitHub Pages URL to the allowed redirect URLs (for example `https://YOUR-USERNAME.github.io/niyam/`). If email confirmation is enabled, open the sign-in link on the same iPhone/browser.

## Sign-in: password + authenticator app (TOTP)
Sign-in is your password, then a 6-digit code from an authenticator app (or a password manager that supports TOTP). No emailed codes or links, so nothing depends on Supabase's email sender.

1. Make sure your account has a password: Supabase -> Authentication -> Users (add the user with a password, auto-confirm on, or reset the password there).
2. Open the app and sign in. The first time it shows a QR code: scan it, ideally on two devices/apps, then type the 6-digit code.
3. Only after that works, run `supabase-mfa.sql` in the SQL Editor. It makes the database refuse tasks to any session that skipped the code step.
4. Turn off "Allow new users to sign up" (Authentication -> Sign In / Providers) so nobody else can create an account.

Lost phone or forgotten password: fix it from the Supabase dashboard (Authentication -> Users: reset the password or delete the MFA factor), since you own the project.

## 3. Publish free using GitHub Pages (iPhone Safari)
1. Sign in at GitHub in Safari and create a public repository named `niyam`.
2. Upload all files from this folder to the repository root (not the folder itself).
3. In the repository, open **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**, branch `main`, folder `/ (root)`, then Save.
5. Wait for the Pages URL shown there. Add that URL to Supabase's allowed redirect URLs.

## 4. Add to iPhone Home Screen
1. Open the GitHub Pages URL in Safari.
2. Tap Share → **Add to Home Screen**.
3. Open Niyam from its new Home Screen icon.

## Data and privacy
- Before Supabase is configured, tasks are saved in this browser's local storage only.
- With Supabase configured and signed in, tasks are synced to the signed-in account. Row-level security restricts each user to their own records.
- Local browser storage remains as a convenience cache. Clearing Safari website data can remove that cache, but cloud records remain in Supabase.
- This is a personal planner, not a high-availability service. Supabase free-tier quotas and inactivity/pause policies may change.
- Do not publish private personal notes on a shared device.
