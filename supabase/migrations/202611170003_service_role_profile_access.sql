-- Server-side account provisioning writes member profiles with the service-role client.
grant usage on schema public to service_role;
grant select, insert, update, delete on table public.campusclass_profiles to service_role;
