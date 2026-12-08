-- KOMERZA E1-02/E1-03: Core schema (proposed, NOT executed)
-- Requires: PostgreSQL (Supabase). No floats for money/rates.

create extension if not exists pgcrypto;

do $$ begin
  create type tenant_status as enum ('active','suspended','trial','inactive');
exception when duplicate_object then null; end $$;
do $$ begin
  create type membership_status as enum ('active','invited','disabled');
exception when duplicate_object then null; end $$;
do $$ begin
  create type audit_action as enum ('create','update','delete','login','logout','role_change','permission_change','settings_change','rate_change');
exception when duplicate_object then null; end $$;

create table if not exists tenants (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  status tenant_status not null default 'trial',
  country_code text not null default 'VE',
  timezone text not null default 'America/Caracas',
  default_currency_code text not null default 'VES',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists profiles (
  id uuid primary key, -- matches auth.users.id
  email text not null,
  full_name text not null,
  is_platform_admin boolean not null default false,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists branches (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references tenants(id) on delete restrict,
  name text not null,
  address text,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (tenant_id, name)
);
create index if not exists branches_tenant_idx on branches(tenant_id);

create table if not exists memberships (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references tenants(id) on delete restrict,
  user_id uuid not null references profiles(id) on delete restrict,
  branch_id uuid references branches(id) on delete set null,
  status membership_status not null default 'active',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (tenant_id, user_id)
);
create index if not exists memberships_tenant_idx on memberships(tenant_id);
create index if not exists memberships_user_idx on memberships(user_id);

create table if not exists roles (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references tenants(id) on delete restrict,
  name text not null,
  description text,
  is_system boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (tenant_id, name)
);
create index if not exists roles_tenant_idx on roles(tenant_id);

create table if not exists permissions (
  id uuid primary key default gen_random_uuid(),
  key text not null unique,
  description text,
  created_at timestamptz not null default now()
);

create table if not exists role_permissions (
  tenant_id uuid not null references tenants(id) on delete cascade,
  role_id uuid not null references roles(id) on delete cascade,
  permission_id uuid not null references permissions(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (tenant_id, role_id, permission_id)
);
create index if not exists role_permissions_tenant_idx on role_permissions(tenant_id);

create table if not exists membership_roles (
  tenant_id uuid not null references tenants(id) on delete cascade,
  membership_id uuid not null references memberships(id) on delete cascade,
  role_id uuid not null references roles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (tenant_id, membership_id, role_id)
);
create index if not exists membership_roles_tenant_idx on membership_roles(tenant_id);

create table if not exists currencies (
  code text primary key,
  name text not null,
  symbol text not null,
  decimal_places numeric(2,0) not null default 2,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists exchange_rates (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references tenants(id) on delete restrict,
  base_currency_code text not null references currencies(code),
  quote_currency_code text not null references currencies(code),
  rate numeric(18,8) not null check (rate > 0),
  source text not null default 'manual',
  effective_at timestamptz not null,
  created_at timestamptz not null default now(),
  created_by uuid references profiles(id),
  constraint exchange_rates_distinct_currencies check (base_currency_code <> quote_currency_code)
);
create index if not exists exchange_rates_tenant_idx on exchange_rates(tenant_id);
create index if not exists exchange_rates_pair_effective_idx on exchange_rates(tenant_id, base_currency_code, quote_currency_code, effective_at desc);

create table if not exists tenant_settings (
  tenant_id uuid primary key references tenants(id) on delete cascade,
  default_currency_code text not null default 'VES' references currencies(code),
  business_name text,
  tax_id text,
  address text,
  phone text,
  metadata jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by uuid references profiles(id)
);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid references tenants(id) on delete set null,
  actor_user_id uuid references profiles(id) on delete set null,
  action audit_action not null,
  entity text not null,
  entity_id uuid,
  before jsonb,
  after jsonb,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists audit_logs_tenant_created_idx on audit_logs(tenant_id, created_at desc);
create index if not exists audit_logs_actor_idx on audit_logs(actor_user_id);
create index if not exists audit_logs_entity_idx on audit_logs(entity, entity_id);

-- Seed currencies (idempotent)
insert into currencies (code, name, symbol, decimal_places) values
  ('VES', 'Bolívar venezolano', 'Bs.', 2),
  ('USD', 'Dólar estadounidense', '$', 2)
on conflict (code) do nothing;
