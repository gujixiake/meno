create table if not exists memos (
  id bigint primary key generated always as identity,
  content jsonb default '{}'::jsonb,
  created_at timestamptz default now()
);

-- Insert initial row if table is empty
insert into memos (content)
select '{"nodes":[], "links":[]}'::jsonb
where not exists (select 1 from memos);
