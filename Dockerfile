# CVE-2021-23797: --path-as-is disables URL normalization, which lets requests like
# /static/..%2F..%2Fetc/passwd escape the document root. No upstream fix. The
# only safe config is to drop the flag.
#
# Belt-and-suspenders: switched to the non-root `node` user so a future traversal
# CVE can only read files that user owns, not the container fs at large.

FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY public ./public

ENV NODE_ENV=production
USER node

EXPOSE 8080
CMD ["http-server-node", "./public"]
