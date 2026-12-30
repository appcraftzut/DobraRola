import { createClient } from '@supabase/supabase-js'

// Adres projektu i klucz publiczny (anon / publishable). Nigdy service_role / secret.
const url = import.meta.env.VITE_SUPABASE_URL
const key = import.meta.env.VITE_SUPABASE_ANON_KEY

// null, dopóki zmienne nie są ustawione (.env.local lokalnie, Variables na GitHubie).
export const supabase = url && key ? createClient(url, key) : null
