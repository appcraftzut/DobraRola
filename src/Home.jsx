import { supabase } from './supabase.js'

export default function Home() {
  return (
    <main>
      <h1>Dobra Rola</h1>
      <p>Strona działa. Zacznijcie od pliku <code>src/Home.jsx</code>.</p>
      <p>Supabase: {supabase ? 'skonfigurowane' : 'jeszcze nieskonfigurowane'}</p>
    </main>
  )
}
