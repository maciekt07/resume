ARG TARGETPLATFORM=linux/amd64
FROM --platform=$TARGETPLATFORM ghcr.io/xu-cheng/texlive-alpine-small@sha256:2f81f71846f6416526c63f3fbbbc59733c2cdf7e69fcb7aa99adba186ccb2f09

COPY .devcontainer/install-tex-packages.sh /tmp/install-tex-packages.sh

RUN apk add --no-cache \
      poppler-utils=25.12.0-r1 \
      perl=5.42.3-r0 \
      perl-yaml-tiny=1.76-r0 \
      perl-file-homedir=1.006-r2 \
    && sh /tmp/install-tex-packages.sh \
    && rm /tmp/install-tex-packages.sh
