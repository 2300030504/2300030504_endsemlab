# Stage 1: build
FROM node:20-alpine AS build
WORKDIR /app

# Install dependencies
COPY package*.json ./
# If you use yarn, replace with yarn commands
RUN npm ci --production=false

# Copy source and build
COPY . .
# Ensure build script exists (for CRA it's "build")
RUN npm run build

# Stage 2: serve with nginx
FROM nginx:stable-alpine
# Remove default nginx html
RUN rm -rf /usr/share/nginx/html/*

# Copy built static files from previous stage
COPY --from=build /app/dist /usr/share/nginx/html

# Optional: copy a custom nginx config (see below)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80 and set the container command
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
