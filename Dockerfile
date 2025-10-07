FROM hugomods/hugo:exts-0.151.0 AS builder

WORKDIR /src

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

RUN hugo --minify --gc

FROM nginx:1.27-alpine

COPY --from=builder /src/public /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
