// This is the homepage. Right now it does ONE job, on purpose:
// ask the database "what fellowships exist?" and show them on screen.
// This proves the database, the app, and the live website are all
// truly connected before we build anything more complicated on top.

import { supabase } from "@/lib/supabaseClient";

export default async function HomePage() {
  const { data: fellowships, error } = await supabase
    .from("fellowships")
    .select("id, name, initiator_name, initiator_phone")
    .order("name");

  return (
    <main className="min-h-screen px-5 pt-8 pb-16 max-w-md mx-auto">
      <p className="text-xs tracking-[0.18em] uppercase text-gold font-semibold">
        TPM Fellowships
      </p>
      <h1 className="font-display text-2xl font-semibold mt-1 mb-6">
        Fellowships
      </h1>

      {error && (
        <div className="bg-white border border-cardBorder rounded-2xl p-4 text-danger text-sm">
          Couldn't reach the database: {error.message}
          <p className="text-muted text-xs mt-2">
            Double-check your Supabase URL and key are set correctly in Vercel's
            Environment Variables.
          </p>
        </div>
      )}

      {!error && fellowships?.length === 0 && (
        <div className="bg-white border border-cardBorder rounded-2xl p-4 text-mutedDark text-sm">
          Connected to the database successfully — but no fellowships are in it
          yet. Run <code>supabase/seed.sql</code> in the Supabase SQL Editor to
          add them.
        </div>
      )}

      <div className="space-y-3">
        {fellowships?.map((f) => (
          <div
            key={f.id}
            className="bg-white rounded-2xl p-4 border border-cardBorder"
          >
            <h2 className="font-display font-semibold text-[15px]">
              {f.name}
            </h2>
            <p className="text-xs text-mutedDark mt-1">
              {f.initiator_name} · {f.initiator_phone}
            </p>
          </div>
        ))}
      </div>
    </main>
  );
}
