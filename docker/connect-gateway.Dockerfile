# Connect gateway — generated. DO NOT EDIT.
#   docker build -f docker/connect-gateway.Dockerfile -t connect-gateway .
#   docker run --rm connect-gateway --tcp 0.0.0.0:50211 --backend http://backend:8080
FROM rust:1-bookworm AS build
WORKDIR /src
COPY Cargo.toml ./Cargo.toml
COPY src ./src
RUN cargo build --release
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates && rm -rf /var/lib/apt/lists/*
COPY --from=build /src/target/release/connect_gateway /usr/local/bin/connect_gateway
ENTRYPOINT ["connect_gateway"]
CMD ["--help"]
