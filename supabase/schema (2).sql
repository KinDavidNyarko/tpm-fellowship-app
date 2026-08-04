-- ============================================================
-- TPM FELLOWSHIPS — DATABASE SCHEMA
-- ============================================================
-- This file creates all the "filing cabinets" (tables) the app
-- needs. You will copy-paste this whole file into Supabase's
-- SQL Editor and click Run, ONE TIME, when setting up.
--
-- Beginner note: a "table" is like a spreadsheet. Each row is
-- one record (one person, one payment, etc). Each column is one
-- piece of information about that record.
-- ============================================================

-- ------------------------------------------------------------
-- FELLOWSHIPS
-- One row per fellowship (Shepherds, Elders, Couples, etc).
-- ------------------------------------------------------------
create table fellowships (
  id text primary key,                 -- short code, e.g. 'shepherds'
  name text not null,                  -- full display name, e.g. 'Shepherds Fellowship'
  initiator_name text,
  initiator_phone text,
  admin_pin text not null,             -- PIN admins type to unlock this fellowship's admin page
  stripe_color_1 text,                 -- for the little color bar on the fellowship card
  stripe_color_2 text,
  pin_prefix text,                     -- the letter new members' passwords start with, e.g. 'S'
  created_at timestamptz default now()
);

-- ------------------------------------------------------------
-- BRANCHES
-- Some fellowships (like Shepherds) are split into branches
-- (LifeSpring, GraceSpring, etc). Not every fellowship has these.
-- ------------------------------------------------------------
create table branches (
  id uuid primary key default gen_random_uuid(),
  fellowship_id text not null references fellowships(id) on delete cascade,
  name text not null
);

-- ------------------------------------------------------------
-- PEOPLE
-- One row per real human being in the church, regardless of
-- how many fellowships they belong to. This links to Supabase's
-- built-in auth system via auth_user_id (more on that later —
-- for now just know it's how the app knows "who is logged in").
-- ------------------------------------------------------------
create table people (
  id uuid primary key default gen_random_uuid(),
  auth_user_id uuid unique,            -- links to Supabase Auth (filled in when they first log in)
  name text not null,
  title text,                          -- e.g. 'Shepherd', 'Elder', 'Pastor' — optional
  phone text not null unique,          -- their login identity
  created_at timestamptz default now()
);

-- ------------------------------------------------------------
-- FELLOWSHIP_MEMBERS
-- Which people belong to which fellowships (a person can be in
-- more than one). If they're in a fellowship with branches, we
-- record which branch here too.
-- ------------------------------------------------------------
create table fellowship_members (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references people(id) on delete cascade,
  fellowship_id text not null references fellowships(id) on delete cascade,
  branch_id uuid references branches(id),
  joined_at timestamptz default now(),
  unique (person_id, fellowship_id)    -- can't be added to the same fellowship twice
);

-- ------------------------------------------------------------
-- PAYMENTS
-- One row per person, per fellowship, per month, recording how
-- much they've paid so far that month. Status is worked out
-- automatically from the amount (see the function below).
-- ------------------------------------------------------------
create table payments (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references people(id) on delete cascade,
  fellowship_id text not null references fellowships(id) on delete cascade,
  month text not null,                 -- format: '2026-08' (year-month)
  amount numeric not null default 0,
  method text,                         -- 'MTN MoMo', 'Recorded by admin', etc.
  paystack_reference text,             -- filled in once we wire up real Mobile Money
  paid_at timestamptz,
  unique (person_id, fellowship_id, month)
);

-- Work out Paid / Part-Paid / Not-Paid automatically from the amount,
-- so nothing ever gets out of sync. (₵50 is full dues — change the
-- 50 below if that ever changes.)
create or replace function payment_status(amount numeric)
returns text as $$
begin
  if amount >= 50 then return 'paid';
  elsif amount > 0 then return 'partial';
  else return 'unpaid';
  end if;
end;
$$ language plpgsql immutable;

-- ------------------------------------------------------------
-- ANNOUNCEMENTS
-- Notices shown to members of a specific fellowship.
-- ------------------------------------------------------------
create table announcements (
  id uuid primary key default gen_random_uuid(),
  fellowship_id text not null references fellowships(id) on delete cascade,
  title text not null,
  body text,
  event_date text,                     -- kept as free text, e.g. 'Every Wednesday, 7:00 PM'
  venue text,
  is_online boolean default false,
  created_at timestamptz default now()
);

-- ------------------------------------------------------------
-- COMPLAINTS
-- Feedback/complaints submitted from My Status.
-- ------------------------------------------------------------
create table complaints (
  id uuid primary key default gen_random_uuid(),
  person_id uuid references people(id) on delete set null,
  fellowship_id text references fellowships(id),   -- null = general/church-wide
  message text not null,
  status text not null default 'open',
  created_at timestamptz default now()
);

-- ============================================================
-- That's the whole foundation: 6 tables, one helper function.
-- Next step (once this is running): connect a real app to it.
-- ============================================================
