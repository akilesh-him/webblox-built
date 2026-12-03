# Roblox's official browser client (WebClientApp), self-hosted.
# The engine (~255 MB) is not in this repo, so it is pulled from Roblox's CDN
# at image build time; the server streams it from disk at request time.
FROM oven/bun:latest
WORKDIR /app
ENV NODE_ENV=production

COPY package.json bun.lock* ./
RUN bun install --frozen-lockfile || bun install

COPY . .
RUN bun run fetch:webblox

EXPOSE 8080
CMD ["bun", "server.ts"]
