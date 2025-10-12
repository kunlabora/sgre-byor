FROM node:18 AS build

WORKDIR /src/build-your-own-radar

COPY . ./

# 4 rings and 4 quadrants are required
# ✅ Adopt - Actively use and promote — proven, valuable, and aligned with our goals.
# 🔄 Retain - Still effective — keep using where in place, but don’t prioritize for new use.
# ⚠️ Avoid - Do not adopt — presents risks, low value, or better options exist.
# 🔁 Switch - Actively move away — in use today but should be phased out for better alternatives.
ENV RINGS='["Adopt", "Retain", "Avoid", "Switch"]'
ENV QUADRANTS='["Data", "Tools", "Custom Development", "Infrastructure & Runtime"]'

RUN npm ci
RUN npm run build:prod


FROM nginx:1.19.2-alpine

WORKDIR /opt/build-your-own-radar
RUN mkdir files

COPY --from=build /src/build-your-own-radar/dist ./
COPY --from=build /src/build-your-own-radar/default.template /etc/nginx/conf.d/default.conf
