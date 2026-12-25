const SUPABASE_URL = "https://mjfvilbuexaxrtqwumyq.supabase.co";
const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_OPnMZQ-T9JvCv_I6J85vWQ_8Sr-b-_S";

const db = window.supabase.createClient(
    SUPABASE_URL,
    SUPABASE_PUBLISHABLE_KEY
);