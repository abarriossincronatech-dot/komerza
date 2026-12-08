-- KOMERZA E1-03: RLS baseline (proposed, NOT executed)
-- Principle: deny by default. Tenant isolation by tenant_id + active membership.
-- IMPORTANT: RBAC por permiso fino se aplica en backend; estas políticas son barrera de aislamiento.
-- Endurecer con funciones has_permission() cuando se conecte el entorno dev.

alter table tenants enable row level security;
alter table profiles enable row level security;
alter table branches enable row level security;
alter table memberships enable row level security;
alter table roles enable row level security;
alter table permissions enable row level security;
alter table role_permissions enable row level security;
alter table membership_roles enable row level security;
alter table currencies enable row level security;
alter table exchange_rates enable row level security;
alter table tenant_settings enable row level security;
alter table audit_logs enable row level security;

create or replace function public.is_platform_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.is_platform_admin = true and p.is_active = true
  );
$$;

create or replace function public.is_tenant_member(p_tenant_id uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.memberships m
    where m.tenant_id = p_tenant_id
      and m.user_id = auth.uid()
      and m.status = 'active'
  );
$$;

-- profiles
drop policy if exists profiles_select_self on profiles;
create policy profiles_select_self on profiles for select
  using (id = auth.uid() or public.is_platform_admin());
drop policy if exists profiles_update_self on profiles;
create policy profiles_update_self on profiles for update
  using (id = auth.uid() or public.is_platform_admin())
  with check (id = auth.uid() or public.is_platform_admin());
drop policy if exists profiles_insert_platform_admin on profiles;
create policy profiles_insert_platform_admin on profiles for insert
  with check (public.is_platform_admin() or id = auth.uid());

-- tenants
drop policy if exists tenants_select_member on tenants;
create policy tenants_select_member on tenants for select
  using (public.is_platform_admin() or public.is_tenant_member(id));
drop policy if exists tenants_insert_platform_admin on tenants;
create policy tenants_insert_platform_admin on tenants for insert
  with check (public.is_platform_admin());
drop policy if exists tenants_update_platform_admin on tenants;
create policy tenants_update_platform_admin on tenants for update
  using (public.is_platform_admin()) with check (public.is_platform_admin());

-- branches (miembros leen; escritura restringida a admin plataforma por ahora; backend/RBAC fino en E1-05)
drop policy if exists branches_select on branches;
create policy branches_select on branches for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists branches_insert on branches;
create policy branches_insert on branches for insert
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists branches_update on branches;
create policy branches_update on branches for update
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id))
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists branches_delete on branches;
create policy branches_delete on branches for delete
  using (public.is_platform_admin());

-- memberships
drop policy if exists memberships_select on memberships;
create policy memberships_select on memberships for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id) or user_id = auth.uid());
drop policy if exists memberships_insert on memberships;
create policy memberships_insert on memberships for insert
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists memberships_update on memberships;
create policy memberships_update on memberships for update
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id))
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists memberships_delete on memberships;
create policy memberships_delete on memberships for delete
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));

-- roles (sensible: lectura miembros, escritura solo platform admin hasta RBAC SQL)
drop policy if exists roles_select on roles;
create policy roles_select on roles for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists roles_insert on roles;
create policy roles_insert on roles for insert
  with check (public.is_platform_admin());
drop policy if exists roles_update on roles;
create policy roles_update on roles for update
  using (public.is_platform_admin()) with check (public.is_platform_admin());
drop policy if exists roles_delete on roles;
create policy roles_delete on roles for delete using (public.is_platform_admin());

-- permissions catalog
drop policy if exists permissions_select on permissions;
create policy permissions_select on permissions for select using (auth.uid() is not null);
drop policy if exists permissions_insert on permissions;
create policy permissions_insert on permissions for insert with check (public.is_platform_admin());
drop policy if exists permissions_update on permissions;
create policy permissions_update on permissions for update using (public.is_platform_admin()) with check (public.is_platform_admin());
drop policy if exists permissions_delete on permissions;
create policy permissions_delete on permissions for delete using (public.is_platform_admin());

-- role_permissions (sensible)
drop policy if exists role_permissions_select on role_permissions;
create policy role_permissions_select on role_permissions for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists role_permissions_insert on role_permissions;
create policy role_permissions_insert on role_permissions for insert with check (public.is_platform_admin());
drop policy if exists role_permissions_delete on role_permissions;
create policy role_permissions_delete on role_permissions for delete using (public.is_platform_admin());

-- membership_roles (sensible)
drop policy if exists membership_roles_select on membership_roles;
create policy membership_roles_select on membership_roles for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists membership_roles_insert on membership_roles;
create policy membership_roles_insert on membership_roles for insert with check (public.is_platform_admin());
drop policy if exists membership_roles_delete on membership_roles;
create policy membership_roles_delete on membership_roles for delete using (public.is_platform_admin());

-- currencies
drop policy if exists currencies_select on currencies;
create policy currencies_select on currencies for select using (auth.uid() is not null);
drop policy if exists currencies_insert on currencies;
create policy currencies_insert on currencies for insert with check (public.is_platform_admin());
drop policy if exists currencies_update on currencies;
create policy currencies_update on currencies for update using (public.is_platform_admin()) with check (public.is_platform_admin());

-- exchange_rates (tenant-scoped; escritura requiere membresía; backend valida permiso exchange_rate.write)
drop policy if exists exchange_rates_select on exchange_rates;
create policy exchange_rates_select on exchange_rates for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists exchange_rates_insert on exchange_rates;
create policy exchange_rates_insert on exchange_rates for insert
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists exchange_rates_update on exchange_rates;
create policy exchange_rates_update on exchange_rates for update
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id))
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists exchange_rates_delete on exchange_rates;
create policy exchange_rates_delete on exchange_rates for delete using (public.is_platform_admin());

-- tenant_settings
drop policy if exists tenant_settings_select on tenant_settings;
create policy tenant_settings_select on tenant_settings for select
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists tenant_settings_insert on tenant_settings;
create policy tenant_settings_insert on tenant_settings for insert
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));
drop policy if exists tenant_settings_update on tenant_settings;
create policy tenant_settings_update on tenant_settings for update
  using (public.is_platform_admin() or public.is_tenant_member(tenant_id))
  with check (public.is_platform_admin() or public.is_tenant_member(tenant_id));

-- audit_logs (append-only esperado; delete/update restringido)
drop policy if exists audit_logs_select on audit_logs;
create policy audit_logs_select on audit_logs for select
  using (public.is_platform_admin() or (tenant_id is not null and public.is_tenant_member(tenant_id)));
drop policy if exists audit_logs_insert on audit_logs;
create policy audit_logs_insert on audit_logs for insert
  with check (public.is_platform_admin() or (tenant_id is not null and public.is_tenant_member(tenant_id)));
drop policy if exists audit_logs_update on audit_logs;
create policy audit_logs_update on audit_logs for update using (public.is_platform_admin()) with check (public.is_platform_admin());
drop policy if exists audit_logs_delete on audit_logs;
create policy audit_logs_delete on audit_logs for delete using (public.is_platform_admin());
