# Imagem de produção do front: builda o React com Vite e serve com nginx.
# O nginx também repassa /api/* e /rails/* para o container da API
# (ver nginx/default.conf.template e docker-compose.prod.yml no repositório da API).

FROM node:20-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

# Front e API no mesmo domínio: o axios chama /api/... e o nginx encaminha.
ARG VITE_API_URL=/api
ENV VITE_API_URL=$VITE_API_URL
RUN npm run build


FROM nginx:1.27-alpine

# A imagem oficial do nginx processa /etc/nginx/templates/*.template com envsubst
# na inicialização, gerando /etc/nginx/conf.d/default.conf (usa PUBLIC_HOST).
COPY nginx/default.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
