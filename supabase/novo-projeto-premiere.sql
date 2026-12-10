-- PPO ESTÚDIOS — NOVO PROJETO SUPABASE
-- Execute este arquivo UMA VEZ no SQL Editor do projeto:
-- https://axaghssgozzegupjjuhf.supabase.co
--
-- O cronômetro começa com datas futuras de teste:
-- liberação do site em aproximadamente 2 minutos e estreia em 7 minutos.
-- Depois, você poderá alterar tudo pelo botão ⚡ no próprio site.

create table if not exists public.premiere_control (
  id smallint primary key check (id = 1),
  available_at timestamptz not null,
  premiere_at timestamptz not null,
  enabled boolean not null default true,
  paused_at timestamptz null,
  owner_id uuid null references auth.users(id) on delete set null
);

alter table public.premiere_control
  add column if not exists paused_at timestamptz null;
alter table public.premiere_control
  add column if not exists owner_id uuid null references auth.users(id) on delete set null;

insert into public.premiere_control (id, available_at, premiere_at, enabled)
values (1, now() + interval '2 minutes', now() + interval '7 minutes', true)
on conflict (id) do nothing;

-- Autoriza a conta de administrador informada pelo proprietário do projeto.
-- Este UUID precisa existir em Authentication > Users neste NOVO projeto.
update public.premiere_control
set owner_id = '28b521d9-ccb2-4265-bd3e-94e69a665cdf'
where id = 1;

alter table public.premiere_control enable row level security;

drop policy if exists "Public can read premiere schedule" on public.premiere_control;
create policy "Public can read premiere schedule"
on public.premiere_control for select
to anon, authenticated
using (true);

drop policy if exists "Only premiere owner can update schedule" on public.premiere_control;
create policy "Only premiere owner can update schedule"
on public.premiere_control for update
to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

grant select (id, available_at, premiere_at, enabled, paused_at)
on public.premiere_control to anon, authenticated;
grant update (available_at, premiere_at, enabled, paused_at)
on public.premiere_control to authenticated;

create or replace function public.get_premiere_control()
returns table (
  available_at timestamptz,
  premiere_at timestamptz,
  enabled boolean,
  paused_at timestamptz,
  server_now timestamptz
)
language sql
stable
security definer
set search_path = public
as $$
  select p.available_at, p.premiere_at, p.enabled, p.paused_at, now()
  from public.premiere_control p
  where p.id = 1;
$$;

grant execute on function public.get_premiere_control() to anon, authenticated;

-- Confira se a conta administradora foi associada:
select id, available_at, premiere_at, enabled, owner_id
from public.premiere_control
where id = 1;
