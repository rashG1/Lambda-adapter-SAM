# ---------- Stage 1: Build ----------
FROM node:20-slim AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY tsconfig.json ./
COPY src ./src
RUN npm run build


# ---------- Stage 2: Lambda Runtime ----------
FROM public.ecr.aws/lambda/nodejs:20

WORKDIR /var/task

# Copy Web Adapter EXTENSION (this is key)
COPY --from=public.ecr.aws/awsguru/aws-lambda-adapter:0.9.1 \
  /lambda-adapter /opt/extensions/lambda-adapter

# Copy app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules

# Your app must listen on PORT (default 8080)
ENV PORT=8080

# Start your web server
CMD ["node", "dist/index.js"]
