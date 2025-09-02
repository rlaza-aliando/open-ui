# Etapa 1: build del frontend
FROM node:18 AS frontend-builder
WORKDIR /app
COPY package*.json ./
RUN npm install --legacy-peer-deps
RUN npm install @tiptap/suggestion --legacy-peer-deps && \
    npm install y-protocols --legacy-peer-deps
COPY . .
RUN node --max-old-space-size=4096 node_modules/vite/bin/vite.js build

# Etapa 2: usar backend oficial + tu frontend
FROM ghcr.io/open-webui/open-webui:main
WORKDIR /app

# Sobrescribir el build frontend por el tuyo
COPY --from=frontend-builder /app/build /app/frontend/build
COPY --from=frontend-builder /app/static /app/frontend/build
