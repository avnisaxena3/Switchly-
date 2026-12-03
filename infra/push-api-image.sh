
#!/usr/bin/env bash
# Builds the Switchly API image for both Mac (arm64) and Windows/Linux (amd64),
# and pushes it to Docker Hub as :latest.

set -euo pipefail

IMAGE="avniondocker/switchly-api:latest"
BUILDER="switchly-builder"
API_DIR="$(cd "$(dirname "$0")/../api" && pwd)"

# Create a reusable multi-platform builder if it doesn't exist.
if ! docker buildx inspect "$BUILDER" >/dev/null 2>&1; then
  docker buildx create --name "$BUILDER" --driver docker-container
fi

docker buildx build \
  --builder "$BUILDER" \
  --platform linux/amd64,linux/arm64 \
  --tag "$IMAGE" \
  --push \
  "$API_DIR"

echo "Pushed $IMAGE"
