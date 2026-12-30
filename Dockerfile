# Budowa frontendu React (Vite) i serwowanie gotowych plikow przez nginx bez uprawnien roota.
# Na serwerze nie wykonuje sie zaden kod aplikacji: tylko statyczne pliki.

# 1) Budowanie
FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
# Adres projektu Supabase i klucz "anon" (publiczny z zalozenia). NIGDY klucza service_role.
ARG VITE_SUPABASE_URL
ARG VITE_SUPABASE_ANON_KEY
ARG GIT_SHA=dev
ENV VITE_SUPABASE_URL=$VITE_SUPABASE_URL \
    VITE_SUPABASE_ANON_KEY=$VITE_SUPABASE_ANON_KEY
RUN npm run build && echo "$GIT_SHA" > dist/version.txt

# 2) Serwowanie (nginx bez roota, port 8080)
FROM nginxinc/nginx-unprivileged:stable-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1:8080/version.txt >/dev/null || exit 1
