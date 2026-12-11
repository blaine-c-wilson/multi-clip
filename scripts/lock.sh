#!/usr/bin/env bash
# Regenerates the hash-locked requirements files from the .in files.
# Usage: scripts/lock.sh YYYY-MM-DD [--upgrade]
#   YYYY-MM-DD is the cooldown cutoff: the date 14 days ago.
#   Without --upgrade, packages already locked keep their versions (handy when
#   only adding a package); with it, everything moves to the newest release
#   before the cutoff.
set -euo pipefail

CUTOFF="${1:?Pass the cooldown cutoff date, e.g. scripts/lock.sh 2026-11-26}"

# Cooldown exceptions: packages allowed past the cutoff because the newer
# release fixes a known vulnerability. Remove an entry once CUTOFF passes its date.
EXCEPTIONS=(
)

OPTS=(--universal --python-version 3.12 --generate-hashes --exclude-newer "$CUTOFF" "${EXCEPTIONS[@]}" "${@:2}")

uv pip compile "${OPTS[@]}" requirements.in -o requirements.txt
uv pip compile "${OPTS[@]}" requirements.in requirements-dev.in -o requirements-dev.txt
