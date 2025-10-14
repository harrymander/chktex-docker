FROM alpine:3 AS build

RUN apk update --no-cache && apk add --no-cache \
    alpine-sdk \
    autoconf \
    automake \
    pcre2-dev

ADD --checksum=sha256:6b852d1f6dec292c6ecb1a04154dcf2edc8598a2dd73c974ebe183b53cd26d03 \
    https://cgit.git.savannah.gnu.org/cgit/chktex.git/snapshot/chktex-version-1.7.9.tar.gz \
    /src/

WORKDIR /src
RUN tar xzvf /src/chktex-version-1.7.9.tar.gz

WORKDIR /src/chktex-version-1.7.9/chktex
RUN ./autogen.sh
RUN ./configure && make -j

FROM alpine:3

COPY --from=build /src/chktex-version-1.7.9/chktex/chktex /usr/local/bin/chktex
COPY --from=build /src/chktex-version-1.7.9/chktex/chktexrc /usr/local/etc/chktexrc
