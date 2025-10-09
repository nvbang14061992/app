FROM node:22.7.0 AS build

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npx prisma generate

RUN npm run build

RUN npm run build

RUN npm prune --production

CMD ["node", "dist/main"]

FROM node:22.7.0-alpine AS start

WORKDIR /app

COPY --from=build /app/dist ./dist

COPY --from=build ./app/generated ./generated

COPY --from=build ./app/node_modules ./node_modules

CMD ["node", "dist/main"]
