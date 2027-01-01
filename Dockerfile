FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

RUN apk add --no-cache \
        gcc \
        guile-dev \
        musl-dev && \
    # Remove link-time optimization
    rm -f \
        /usr/libexec/gcc/x86_64-alpine-linux-musl/*/lto1 \
        /usr/libexec/gcc/x86_64-alpine-linux-musl/*/lto-wrapper \
        /usr/bin/lto-dump && \
    # Remove split debug info    
    rm -f /usr/bin/dwp && \
    # Remove GCC sanitizers
    rm -f \
        /usr/lib/libasan.so* \
        /usr/lib/libtsan.so* \
        /usr/lib/libubsan.so* && \
    # Remove large static archives
    rm -f \
        /usr/lib/libguile-*.a \
        /usr/lib/libgmp.a \
        /usr/lib/libltdl.a

ENV GUILE_AUTO_COMPILE=0

WORKDIR /opt/test-runner
COPY bin/ bin/
COPY code/ code/

ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
