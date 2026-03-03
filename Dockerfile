FROM node:20-slim

# Enable Corepack for pnpm
RUN corepack enable

WORKDIR /app

# Set pnpm home and store directory globally
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

# Copy dependency files
COPY package.json pnpm-lock.yaml* ./

# Corrected pnpm install step
# Using --mount=type=cache to cache the pnpm store for faster subsequent builds
RUN --mount=type=cache,id=pnpm-store,target=/pnpm/store \
    pnpm config set store-dir /pnpm/store && \
    pnpm install --frozen-lockfile=false --shamefully-hoist

# Copy the rest of the application
COPY . .

# Placeholder for APK build command
CMD ["pnpm", "run", "build:android"]
