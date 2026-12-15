#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

IMAGE=$(cat security/.gitleaks-image)

if [ "$(git rev-parse --is-shallow-repository)" != "false" ]; then
    echo "ERROR: Complete Git history required"
    exit 1
fi

docker run --rm --network none \
  -v "$PWD:/repo:ro" \
  "$IMAGE" git /repo \
  --config /repo/security/gitleaks.toml \
  --redact=100 \
  --exit-code 42 \
  --no-banner

echo "PASS: Git history security gate"
