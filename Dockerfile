# FROM node:22-alpine
# WORKDIR /app
# COPY package*.json /app
# RUN npm install
# COPY . .
# EXPOSE 8080
# CMD ["node", "server.js"]

FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json /app
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
