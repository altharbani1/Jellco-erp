#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
: "${FRAPPE_DOCKER_REF:?Set FRAPPE_DOCKER_REF to a reviewed upstream commit SHA}"
[[ "$FRAPPE_DOCKER_REF" =~ ^[0-9a-f]{40}$ ]] || { echo 'Use a full commit SHA'; exit 1; }
command -v git >/dev/null
command -v docker >/dev/null
docker compose version
TARGET="$ROOT/.runtime/frappe_docker"
mkdir -p "$ROOT/.runtime"
if [[ ! -d "$TARGET/.git" ]]; then git clone https://github.com/frappe/frappe_docker.git "$TARGET"; fi
git -C "$TARGET" fetch origin "$FRAPPE_DOCKER_REF"
git -C "$TARGET" checkout --detach "$FRAPPE_DOCKER_REF"
echo "Upstream checked out at $TARGET. Review upstream development instructions before starting services."
