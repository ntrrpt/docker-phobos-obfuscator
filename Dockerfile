FROM alpine AS builder

RUN apk add --no-cache --progress build-base git

ARG REPO_URL="https://github.com/Ground-Zerro/Phobos"
ARG GIT_BRANCH="main"
RUN git clone -b ${GIT_BRANCH} ${REPO_URL} /src

ARG GIT_TAG
RUN if [ -n "${GIT_TAG:-}" ]; then \
        git checkout tags/${GIT_TAG}; \
    fi

WORKDIR /src/src/phobos-obfuscator

ARG TARGETPLATFORM
ARG RELEASE
RUN make clean && make all LDFLAGS="-static"



FROM scratch

WORKDIR /app

COPY --from=builder /src/src/phobos-obfuscator/wg-obfuscator ./wg-obfuscator
COPY --from=builder /src/src/phobos-obfuscator/wg-obfuscator.conf /etc/wg-obfuscator/wg-obfuscator.conf

ENTRYPOINT ["./wg-obfuscator", "-c", "/etc/wg-obfuscator/wg-obfuscator.conf"]
