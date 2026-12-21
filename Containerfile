FROM docker.io/oven/bun:1.5.0-alpine@sha256:7e147893b5d516a55e86dddb9e2613c9ff255533f43d88ae870f5fc86e897645 AS build
WORKDIR /usr/src/app

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . .
ENV NODE_ENV=production
RUN bun run build

FROM docker.io/library/caddy:2.11.9-alpine@sha256:003a97808e781aa9f7e75cc2f43d34d461099031faf5e20faefb9f61126836f0 AS release

# Alpine fixes ship before the upstream image is rebuilt: apply them at build
# time so the Trivy scan does not block on already patched packages.
RUN apk upgrade --no-cache

COPY --from=build /usr/src/app/dist /usr/share/caddy
COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=build /usr/src/app/csp_header.caddy /etc/caddy/csp_header.caddy


USER 1000

EXPOSE 8080