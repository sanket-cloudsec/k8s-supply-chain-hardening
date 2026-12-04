FROM alpine:3.21

RUN addgroup -g 10001 -S appgroup && \
    adduser -u 10001 -S appuser -G appgroup && \
    mkdir -p /app && \
    chown -R appuser:appgroup /app

WORKDIR /app
COPY --chown=appuser:appgroup manifests/ ./manifests/

USER 10001:10001
CMD ["sh", "-c", "echo 'cloudsec-api hardened supply-chain artifact ready'"]