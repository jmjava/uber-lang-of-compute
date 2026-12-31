#!/usr/bin/env bash
# Cursor Cloud install entrypoint for kbl-research.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ "${CLOUD_INSTALL_SKIP_SYSTEM_DEPS:-}" == "1" ]]; then
  echo "kbl-research install ok (CLOUD_INSTALL_SKIP_SYSTEM_DEPS=1)"
  exit 0
fi

exec bash "${ROOT}/lab/scripts/research-install.sh"