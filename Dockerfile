FROM nginx:alpine

COPY index.html /usr/share/nginx/html/
COPY css/ /usr/share/nginx/html/css/
COPY js/ /usr/share/nginx/html/js/
COPY nginx/default.conf.template /etc/nginx/templates/default.conf.template

ENV NGINX_ENVSUBST_FILTER="^(UPSTREAM_SCHEME|UPSTREAM_HOST)$"
ENV UPSTREAM_SCHEME=https
ENV UPSTREAM_HOST=jsonplaceholder.typicode.com