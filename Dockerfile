# Stage 1: Build
FROM node:20-alpine AS builder
WORKDIR /app
# Copy package.json FIRST — cache this layer so npm ci only reruns when deps change
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# Stage 2: Production
FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
EXPOSE 3000
CMD ["node", "dist/index.js"]
