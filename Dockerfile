# Production image: Express API + Vite static assets (works when your PC is off after you deploy).
# Cloud Run, Fly.io, Railway, etc. set PORT at runtime; this app reads process.env.PORT.
FROM node:22-bookworm-slim

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

ENV NODE_ENV=production
ENV PORT=8080
EXPOSE 8080

CMD ["npx", "tsx", "server.ts"]
