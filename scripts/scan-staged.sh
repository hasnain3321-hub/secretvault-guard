#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

IMAGE=$(cat security/.gitleaks-image)

STAGE=$(mktemp -d)

trap 'rm -rf -- "$STAGE"' EXIT

chmod 755 "$STAGE"

git checkout-index --all --prefix="$STAGE/"

echo "Scanning Git index snapshot..."

docker run --rm --network none \
  -v "$STAGE:/scan:ro" \
  -v "$PWD/security/gitleaks.toml:/policy.toml:ro" \
  "$IMAGE" dir /scan \
  --config /policy.toml \
  --redact=100 \
  --exit-code 42 \
  --no-banner

echo "PASS: Secret security gate"
