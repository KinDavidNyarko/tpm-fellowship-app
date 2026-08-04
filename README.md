# TPM Fellowships — Step 1: Set up the database

You don't need to know how to code for this step. Just follow along click by click.

## What you're about to do

Create a free online database (using a service called Supabase), then paste in one file
that builds all the "filing cabinets" the app needs — fellowships, people, payments, and
so on. Takes about 10 minutes.

## Steps

1. **Go to** [supabase.com](https://supabase.com) and click **Start your project**.
2. **Sign up** — easiest is "Continue with GitHub" (if you don't have a GitHub account
   yet, create one first at [github.com](https://github.com) — it's free and just needs
   an email address).
3. Once logged in, click **New project**.
   - **Name**: `tpm-fellowships` (or anything you like)
   - **Database password**: click "Generate a password" and **save it somewhere safe**
     (a notes app is fine) — you'll need it later.
   - **Region**: pick whichever is physically closest to Ghana (usually "West EU" or
     similar — the exact name varies).
   - Click **Create new project**. It takes a minute or two to spin up — that's normal.
4. Once it's ready, look at the left-hand sidebar and click the icon that looks like a
   terminal/database symbol labeled **SQL Editor**.
5. Click **New query**.
6. Open the file `supabase/schema.sql` from this folder (open it in any text editor, or
   even just view it in your browser). **Select all the text and copy it.**
7. **Paste it** into the Supabase SQL Editor box.
8. Click **Run** (bottom right, or press Ctrl+Enter / Cmd+Enter).
9. You should see "Success. No rows returned." That means it worked — your database now
   has all 6 tables.

## How to check it worked

In the left sidebar, click **Table Editor**. You should see a list of tables:
`fellowships`, `branches`, `people`, `fellowship_members`, `payments`, `announcements`,
`complaints`. If you see those, step 1 is done. 🎉

## What's next

Once this is done, tell me and we'll move to step 2: building the actual app screens and
connecting them to this database. We'll also need two pieces of information from this
Supabase project (called the "Project URL" and the "anon key") — I'll show you exactly
where to find them when we get there, so don't worry about it now.

---

*Glossary, since some of these words are new:*
- **Database** — where information is permanently stored (as opposed to the app itself,
  which just displays it).
- **SQL** — the language used to create and talk to database tables. You don't need to
  learn it; the file we gave you already has everything written.
- **Table** — one "filing cabinet" inside the database, like a spreadsheet.

---
---

# Step 2: Put the app on the internet (no coding, no installing anything)

You now have a folder of files that make up a real app. To make it live at a real web
address, we'll use two more free services: **GitHub** (stores the files) and **Vercel**
(builds them into a working website automatically, every time the files change).

## A. Get your two Supabase keys

1. In Supabase, click the gear icon (**Project Settings**) in the left sidebar, then **API**.
2. You'll see **Project URL** and an **anon public** key. Keep this tab open — you'll
   copy-paste these into Vercel in a few steps.

## B. Add the fellowships to your database

1. Back in Supabase's **SQL Editor**, click **New query**.
2. Open `supabase/seed.sql` from this folder, copy all of it, paste it in, click **Run**.
3. Check **Table Editor → fellowships** — you should see all 8 fellowships listed.

## C. Put the code on GitHub

1. Go to [github.com](https://github.com) and log in (or sign up if you haven't).
2. Click the **+** icon top-right → **New repository**.
3. Name it `tpm-fellowships-app`, leave everything else default, click **Create repository**.
4. On the next page, click **uploading an existing file**.
5. Drag in **every file and folder** from the `tpm-fellowships-app` folder I gave you
   (yes, all of them — `app`, `lib`, `supabase`, `package.json`, everything except nothing
   needs to be excluded, GitHub handles it).
6. Scroll down, click **Commit changes**.

## D. Connect Vercel and go live

1. Go to [vercel.com](https://vercel.com) and sign up using **Continue with GitHub** (this
   links the two automatically).
2. Click **Add New… → Project**.
3. Find `tpm-fellowships-app` in the list and click **Import**.
4. Before clicking Deploy, expand **Environment Variables** and add two:
   - Name: `NEXT_PUBLIC_SUPABASE_URL` → Value: (paste your Project URL from part A)
   - Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY` → Value: (paste your anon key from part A)
5. Click **Deploy**. Wait about a minute.
6. You'll get a real web address like `tpm-fellowships-app.vercel.app`. Open it.

## What you should see

A page titled "Fellowships" listing all 8 real fellowships, pulled live from your
database. If you see that — the entire chain (database → app → live website) is
genuinely working. That's a real, deployed, working app, even though it only does one
thing so far.

If instead you see an error message on the page, read what it says — it will usually
point at the two environment variable values being wrong or missing. Come back and tell
me what it says and we'll fix it together.

## What's next

Once you can see your fellowships live on the internet, tell me — we'll add the next
piece: real member logins with OTP, matching what you tested in the prototype.

