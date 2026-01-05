create table daily_quote (
  id uuid primary key default gen_random_uuid(),
  lang text not null,              -- zh / en / ja
  content text not null,
  author text,
  source text,
  quote_date date not null,
  created_at timestamptz default now(),
  unique (lang, quote_date)
);