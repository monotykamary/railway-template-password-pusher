FROM docker.io/pglombardo/pwpush:2.20.1@sha256:e1c6c0c517d74965ddc462621c8ee89b4bc8bee219a85040e4e1183dacb12f95

USER root
RUN apk add --no-cache su-exec
COPY railway-entrypoint.sh /usr/local/bin/railway-entrypoint
RUN chmod +x /usr/local/bin/railway-entrypoint

ENV PORT=3000 \
    HTTP_PORT=5100

EXPOSE 5100
ENTRYPOINT ["/usr/local/bin/railway-entrypoint"]
