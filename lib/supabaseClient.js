// This file creates one connection to your Supabase database that the
// rest of the app can reuse. It reads the two secret-ish values from
// environment variables (set in Vercel's dashboard, not written in code).

import { createClient } from "@supabase/supabase-js";

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

export const supabase = createClient(supabaseUrl, supabaseAnonKey);
