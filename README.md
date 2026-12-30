# Dobra Rola

React (Vite) na froncie, Supabase w chmurze jako backend. Każda zmiana na gałęzi `main` publikuje się sama w ciągu kilku minut.

## Uruchomienie u siebie
Potrzebny Node.js 22.
```
git clone <adres repozytorium>
cd dobra-rola
npm install
npm run dev
```
Skopiuj `.env.example` do `.env.local` i wpisz adres oraz klucz publiczny Supabase.

## Jak wprowadzać zmiany
```
git switch main
git pull
git switch -c nazwa-zmiany
# ...zmiany...
git add .
git commit -m "Co zostało zmienione"
git push -u origin nazwa-zmiany
```
Na GitHubie otwórz Pull Request. Gdy budowanie przejdzie (zielony znaczek) i druga osoba zaakceptuje zmianę, kliknij Merge. Aktualnie opublikowany commit widać pod `/version.txt` na stronie.

## Zasady bezpieczeństwa
- **RLS na każdej tabeli w Supabase**, razem z politykami. Bez tego każdy odwiedzający może czytać i zmieniać dane.
- **Klucz `service_role` / `secret` nigdy nie trafia do kodu ani do repozytorium.** We froncie tylko klucz publiczny (`anon` / `publishable`).
- Każdy ma włączone 2FA na GitHubie.
- Zewnętrzne skrypty, czcionki i API trzeba dopisać w `deploy/nginx.conf` w linii `Content-Security-Policy`, inaczej przeglądarka je zablokuje.

Pliki `Dockerfile`, `deploy/` i `.github/` odpowiadają za publikację. Zmieniajcie je ostrożnie.
