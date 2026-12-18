create table public.word_progress (
  word text primary key check (char_length(word) between 1 and 100),
  status text not null check (status in ('learned', 'practice')),
  updated_at timestamptz not null default now()
);

alter table public.word_progress enable row level security;

create policy "Anyone can read shared word progress"
  on public.word_progress for select
  to anon, authenticated
  using (true);

create policy "Anyone can add shared word progress"
  on public.word_progress for insert
  to anon, authenticated
  with check (true);

create policy "Anyone can update shared word progress"
  on public.word_progress for update
  to anon, authenticated
  using (true)
  with check (true);

create policy "Anyone can remove shared word progress"
  on public.word_progress for delete
  to anon, authenticated
  using (true);

grant select, insert, update, delete on public.word_progress to anon, authenticated;
