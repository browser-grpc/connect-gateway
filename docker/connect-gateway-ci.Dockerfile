# Connect gateway CI — generated. DO NOT EDIT.
# Builds the connect-go Eliza oracle and runs the
# gateway binary e2e against it, all inside the image.
#   docker build -f docker/connect-gateway-ci.Dockerfile -t connect-gateway-ci .
#   docker run --rm connect-gateway-ci
FROM rust:1-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates procps && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://go.dev/dl/go1.26.0.linux-$(dpkg --print-architecture | sed 's/amd64/amd64/;s/arm64/arm64/').tar.gz -o /tmp/go.tgz && tar -C /usr/local -xzf /tmp/go.tgz && rm /tmp/go.tgz
ENV PATH=$PATH:/usr/local/go/bin
WORKDIR /src
COPY Cargo.toml ./Cargo.toml
COPY src ./src
COPY tests ./tests
COPY oracle ./oracle
COPY scripts/run-e2e.sh ./scripts/run-e2e.sh
CMD ["bash", "scripts/run-e2e.sh"]
