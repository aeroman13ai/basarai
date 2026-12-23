-- Newer Supabase projects do not grant API roles access to new public tables
-- automatically, so the backend (service_role) fails with 42501
-- "permission denied for table profiles". Grant exactly what it needs.
-- anon and authenticated stay without access: all data goes through FastAPI.
GRANT SELECT, INSERT, UPDATE, DELETE
  ON profiles, brands, brand_kits, provider_keys, generations
  TO service_role;
