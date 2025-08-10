FROM debian:bookworm-slim AS builder

ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y \
    cmake build-essential flex bison \
    libssl-dev libyaml-dev zlib1g-dev \
    ca-certificates wget && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /src

# バージョン指定（任意）
ARG FLUENT_BIT_VERSION=4.0.5

RUN wget https://github.com/fluent/fluent-bit/archive/refs/tags/v${FLUENT_BIT_VERSION}.tar.gz -O - | tar xvzf - && \
    mv fluent-bit-${FLUENT_BIT_VERSION} fluent-bit

WORKDIR /src/fluent-bit/build
RUN cmake -DFLB_ALL=On -DCMAKE_BUILD_TYPE=Release .. && \
    make -j$(nproc)

# Minimal runtime image
FROM debian:bookworm-slim

RUN apt update && apt-get install -y \
    libssl3 zlib1g libyaml-0-2 && \
    apt clean && rm -rf /var/lib/apt/lists/* && \
    mkdir -p /etc/fluent-bit/ /logs/

COPY --from=builder /src/fluent-bit/build/bin/fluent-bit /bin/fluent-bit
COPY --from=builder /src/fluent-bit/conf /etc/fluent-bit/

VOLUME [ "/logs"]

WORKDIR /etc/fluent-bit/
CMD ["/bin/fluent-bit", "-c", "/etc/fluent-bit/fluent-bit.conf"]
