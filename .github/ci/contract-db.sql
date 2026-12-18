-- The CI PostgreSQL service is disposable. Never run on a developer or hosted database.
-- Reject other database names before creating the bare Supabase prerequisites.
DO $$
BEGIN
  IF current_database() <> 'mimt_ci_contracts' THEN
    RAISE EXCEPTION 'Expected disposable CI contract database';
  END IF;
END;
$$;
CREATE ROLE anon NOLOGIN;
CREATE ROLE authenticated NOLOGIN;
CREATE SCHEMA auth;
CREATE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS 'SELECT NULL::uuid';
REVOKE ALL ON SCHEMA auth FROM PUBLIC;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT EXECUTE ON FUNCTION auth.uid() TO authenticated;
