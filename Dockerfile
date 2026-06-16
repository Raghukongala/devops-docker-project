# ─────────────────────────────────────────────
# STAGE 1 — Builder (installs ALL deps incl. devDeps)
# ─────────────────────────────────────────────
FROM node:20-alpine AS builder

WORKDIR /app

# Copy only package files first → better layer caching
COPY app/package*.json ./

# Install all deps (including devDependencies for build tools)
RUN npm ci

# Copy rest of source
COPY app/ .

# ─────────────────────────────────────────────
# STAGE 2 — Production image (lean, no devDeps)
# ─────────────────────────────────────────────
FROM node:20-alpine AS production

# Security: don't run as root inside container
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Only copy production node_modules + source from builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/index.js ./

# Set ownership to non-root user
RUN chown -R appuser:appgroup /app
USER appuser

# Runtime environment variables (override via docker run -e or ECS task def)
ENV NODE_ENV=production \
    PORT=3000 \
    APP_VERSION=1.0.0

EXPOSE 3000

# Docker health check — hits /health endpoint every 30s
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://localhost:3000/health || exit 1

CMD ["node", "index.js"]
