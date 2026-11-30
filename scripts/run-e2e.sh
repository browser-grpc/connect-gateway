#!/usr/bin/env bash
# Build the Eliza oracle, then run the gateway binary
# e2e against it (ELIZA_ORACLE_BIN points at the build).
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT/oracle/connect-eliza" && go build -o /tmp/eliza-oracle .
cd "$ROOT" && ELIZA_ORACLE_BIN=/tmp/eliza-oracle cargo test --test gateway_e2e
