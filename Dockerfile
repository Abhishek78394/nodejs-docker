# 1. Build Stage
FROM node:18-alpine AS build

# Set working directory
WORKDIR /usr/src/app

# Copy package files and install all dependencies
COPY package*.json ./
RUN npm install

# Copy all source code
COPY . .

# 2. Production Stage
FROM node:18-alpine AS production

WORKDIR /usr/src/app

# Copy only package files and install production dependencies
COPY package*.json ./
RUN npm install --production

# Copy built app files from build stage
COPY --from=build /usr/src/app ./

# Expose the port your app listens on
EXPOSE 3100

# Run the app with Node
CMD ["node", "server.js"]