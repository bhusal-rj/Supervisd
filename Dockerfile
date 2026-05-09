FROM ghcr.io/warpstreamlabs/bento AS bento_source

FROM otel/opentelemetry-collector-contrib AS otel_source

FROM alpine:latest

RUN apk add --no-cache supervisor ca-certificates

COPY --from=bento_source /bento /usr/bin/bento
COPY --from=otel_source /otelcol-contrib /usr/bin/otelcol

RUN mkdir -p /etc/supervisor/conf.d /etc/bento /etc/otel /var/log/bento

COPY supervisord.conf /etc/supervisor/supervisord.conf

ENTRYPOINT [ "/usr/bin/supervisord", "-c", "/etc/supervisor/supervisord.conf"]