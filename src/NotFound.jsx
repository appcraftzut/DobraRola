import { Link } from 'react-router'

export default function NotFound() {
  return (
    <main>
      <h1>Nie ma takiej strony</h1>
      <p><Link to="/">Wróć na stronę główną</Link></p>
    </main>
  )
}
