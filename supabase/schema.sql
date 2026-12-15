-- Initial database schema for future optional accounts and shared shopping lists.
-- Apply only after creating a Supabase project and reviewing the security policies.

create table if not exists public.shopping_lists (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.list_members (
  list_id uuid not null references public.shopping_lists(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'editor' check (role in ('owner', 'editor')),
  primary key (list_id, user_id)
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  emoji text not null default '🛒',
  category text not null default 'Sonstiges'
);

create table if not exists public.shopping_items (
  id uuid primary key default gen_random_uuid(),
  list_id uuid not null references public.shopping_lists(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  custom_name text,
  quantity numeric not null default 1,
  unit text not null default 'Stück',
  is_done boolean not null default false,
  created_at timestamptz not null default now(),
  check (product_id is not null or custom_name is not null)
);

-- RLS and invite flow policies must be completed and security-tested before enabling client writes.
