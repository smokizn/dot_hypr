#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

find "$ROOT_DIR/.config" \
-type f \
\( \
-name "*.sh" \
-o -name "*.py" \
\) \
-exec chmod +x {} +

chmod +x "$ROOT_DIR/bin/"* 2>/dev/null || true

echo "Permissions updated."