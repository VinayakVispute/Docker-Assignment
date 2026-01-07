FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy package files first (layer caching)
COPY package.json .
COPY package-lock.json .

RUN npm install

# Copy source code
COPY src ./src

# Document the exposed port
EXPOSE 3001

CMD ["npm","run","start"]
