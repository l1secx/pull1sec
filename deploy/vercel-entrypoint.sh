#!/bin/sh
set -eu

# Create the first account non-interactively so the SPA can log in on a
# fresh container. The password is supplied as a Vercel environment variable
# and only used when no auth store exists yet.
state_dir="${PULL1SEC_STATE_DIR:-/tmp/pull1sec/state}"

if [ -n "${PULL1SEC_BOOTSTRAP_PASSWORD:-}" ] && [ ! -s "$state_dir/auth.json" ]; then
  printf '%s\n' "$PULL1SEC_BOOTSTRAP_PASSWORD" | \
    python -m pull1sec user set \
      --username "${PULL1SEC_BOOTSTRAP_USER:-demo}" \
      --password-stdin
fi

exec "$@"
