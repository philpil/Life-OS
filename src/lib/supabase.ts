import { createClient } from '@supabase/supabase-js';
const url=import.meta.env.VITE_SUPABASE_URL;
const anon=import.meta.env.VITE_SUPABASE_ANON_KEY;
export const supabase=url&&anon?createClient(url,anon,{auth:{autoRefreshToken:true,persistSession:true,detectSessionInUrl:true}}):null;
export const configured=Boolean(supabase);
