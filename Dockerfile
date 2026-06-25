# ==========================================
# Stage 1: Build & Dependency Installation
# ==========================================
FROM node:18-alpine AS builder

# Set safe working directory inside container
WORKDIR /app

# Copy dependency matrix first to leverage Docker Cache
COPY package.json ./

# Install only required dependencies
RUN npm install

# ==========================================
# Stage 2: Final Production Minimal Image
# ==========================================
FROM node:18-alpine AS runner

WORKDIR /app

# Copy installed node_modules and code from the builder stage
COPY --from=builder /app/node_modules ./node_modules
COPY package.json ./
COPY server.js ./

# Secure Infrastructure: Run as non-root user for security hardening
USER node

# Expose microservice communication port
EXPOSE 3000

# Start the application container
CMD ["node", "server.js"]