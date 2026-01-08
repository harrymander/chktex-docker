FROM alpine:3 AS build

RUN apk update --no-cache && apk add --no-cache \
    alpine-sdk \
    autoconf \
    automake \
    git \
    pcre2-dev

WORKDIR /src
RUN git clone --depth=1 --branch=version-1.7.9 \
    https://https.git.savannah.gnu.org/git/chktex.git chktex

# Check cloned branch matches SHA (if not, will fail due to shallow clone)
RUN git -C chktex checkout f77a853787f6ec9751ecd0846530d50f8a58ff84

WORKDIR /src/chktex/chktex
RUN ./autogen.sh && ./configure && make -j

FROM alpine:3

COPY --from=build /src/chktex/chktex/chktex /usr/local/bin/chktex
COPY --from=build /src/chktex/chktex/chktexrc /usr/local/etc/chktexrc
