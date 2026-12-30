# Dockerfile for the TensorZero gateway (community continuation)
# Build:  docker build -t gabmwiha/tensorzero-gateway:latest .
# Run:    docker run -p 3000:3000 -v $(pwd)/config:/app/config gabmwiha/tensorzero-gateway

FROM rust:1-slim AS builder
WORKDIR /build
RUN apt-get update \
    && apt-get install -y --no-install-recommends pkg-config libssl-dev \
    && rm -rf /var/lib/apt/lists/*
COPY crates/ ./crates/
WORKDIR /build/crates
RUN cargo build --release -p gateway

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY --from=builder /build/crates/target/release/gateway /usr/local/bin/gateway
EXPOSE 3000
ENTRYPOINT ["/usr/local/bin/gateway"]
