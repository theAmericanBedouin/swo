# Build
FROM node:20-alpine AS builder
WORKDIR /app
COPY ../../pnpm-workspace.yaml ../../package.json ../../tsconfig.base.json ./
COPY ../../packages ./packages
COPY ./package.json ./
RUN corepack enable && corepack prepare pnpm@9.0.0 --activate && pnpm install --frozen-lockfile
COPY . .
RUN pnpm build

# Run
FROM node:20-alpine
ENV NODE_ENV=production
WORKDIR /app
COPY --from=builder /app .
EXPOSE 8080
CMD ["pnpm", "start", "-p", "8080"]