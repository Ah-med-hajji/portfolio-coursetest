# Small, unprivileged nginx image (listens on 8080, runs as user 101)
FROM nginxinc/nginx-unprivileged:1.30-alpine

# Version shown in the footer (CI passes the commit SHA)
ARG VERSION=dev

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/

# Stamp the version as root, then drop back to the unprivileged user
USER root
RUN sed -i "s/__VERSION__/${VERSION}/" /usr/share/nginx/html/index.html
USER 101

EXPOSE 8080
HEALTHCHECK --interval=10s --timeout=3s CMD wget -qO- http://127.0.0.1:8080/health.json || exit 1
