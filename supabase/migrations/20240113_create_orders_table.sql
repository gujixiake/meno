
create table if not exists public.orders (
    id uuid default gen_random_uuid() primary key,
    user_id uuid references auth.users(id) on delete cascade not null,
    amount numeric not null,
    status text default 'pending' check (status in ('pending', 'paid', 'cancelled')),
    provider text check (provider in ('alipay', 'wechat')),
    plan_type text check (plan_type in ('monthly', 'yearly', 'lifetime')),
    trade_no text,
    created_at timestamp with time zone default now(),
    updated_at timestamp with time zone default now()
);

-- Enable RLS
alter table public.orders enable row level security;

-- Policy: Users can view their own orders
create policy "Users can view own orders"
    on public.orders for select
    using (auth.uid() = user_id);

-- Policy: Only service role can insert/update (backend) - but for simplicity allow insert for authenticated users if we do client-side init (not recommended but sometimes used). 
-- Better: Only backend creates orders. But Supabase client is used in frontend. 
-- Let's allow users to insert their own orders for now to initiate, but status update should be secure.
create policy "Users can insert own orders"
    on public.orders for insert
    with check (auth.uid() = user_id);

-- Policy: Users cannot update orders (only backend/webhook should update status)
-- We will use service_role key in backend to update status.
