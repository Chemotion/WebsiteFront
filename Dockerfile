FROM node:24.14.1-slim AS build
WORKDIR /opt/app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM node:24.14.1-slim
WORKDIR /opt/app
ENV NODE_ENV=production
COPY --from=build /opt/app/package*.json ./
COPY --from=build /opt/app/node_modules ./node_modules
COPY --from=build /opt/app/.next ./.next
COPY --from=build /opt/app/public ./public
RUN rm -rf /opt/app/.env
EXPOSE 3000
CMD ["npm", "start"]