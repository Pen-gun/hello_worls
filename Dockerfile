FROM node:22-alpine AS deps
RUN corepack enable
WORKDIR ./
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

RUN pnpm build

EXPOSE 3000
CMD["node", "server.js"]