FROM node:20-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY . .

# Explicit EXPOSE — should be the HIGHEST-priority port signal.
EXPOSE 3000
CMD ["node", "server.js"]
