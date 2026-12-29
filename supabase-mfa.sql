-- Run in Supabase: SQL Editor > New query > Run (after supabase-setup.sql).
-- Makes the database refuse ALL access to tasks unless the session has passed
-- the authenticator-app (TOTP) check. A stolen password alone gives a session
-- the database will not serve.
--
-- IMPORTANT: run this only AFTER you have signed in once and enrolled your
-- authenticator app, otherwise the app can't load tasks until you do.

drop policy if exists "Require MFA (aal2) for tasks" on public.tasks;

create policy "Require MFA (aal2) for tasks"
on public.tasks
as restrictive
to authenticated
using ((select auth.jwt() ->> 'aal') = 'aal2');
