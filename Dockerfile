FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY public ./public
EXPOSE 8080
CMD ["http-server-node", "./public", "--path-as-is"]
