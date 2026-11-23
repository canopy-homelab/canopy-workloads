#!/usr/bin/env bash
set -euo pipefail

if [ ! -x /nix/var/nix/profiles/default/bin/nix ] || ! /nix/var/nix/profiles/default/bin/nix --version >/dev/null 2>&1; then
  echo "[entrypoint-nix] /nix/var/nix/profiles/default/bin/nix missing or broken; seeding /nix from /opt/nix-seed.tar.gz..." >&2
  tar -xzf /opt/nix-seed.tar.gz -C /nix
fi

mkdir -p /data/work
chown -R runner:runner /nix /data

if [ -n "${APP_PRIVATE_KEY_B64:-}" ] && [ -z "${APP_PRIVATE_KEY:-}" ]; then
  APP_PRIVATE_KEY="$(printf '%s' "${APP_PRIVATE_KEY_B64}" | base64 -d)"
  export APP_PRIVATE_KEY
  unset APP_PRIVATE_KEY_B64
fi

exec /entrypoint.sh "$@"
