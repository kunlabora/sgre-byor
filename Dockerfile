FROM node:18 AS build

WORKDIR /src/build-your-own-radar

COPY . ./

RUN npm ci
RUN npm run build:prod


FROM nginx:1.19.2-alpine

WORKDIR /opt/build-your-own-radar
RUN mkdir files

COPY --from=build /src/build-your-own-radar/dist ./
COPY --from=build /src/build-your-own-radar/default.template /etc/nginx/conf.d/default.conf
