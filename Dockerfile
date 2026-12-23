FROM nginx:1.30.9-alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
HEALTHCHECK --interval=15s --timeout=5s --retries=5 --start-period=10s \
  CMD wget --spider --tries=1 --no-verbose http://127.0.0.1:80/nginx_status || exit 1
