#!/usr/bin/env bash
# The same three checks as CI and the pre-push hook. Node 22 or later, nothing to install.
set -euo pipefail
cd "$(dirname "$0")/.."

node scripts/lint.mjs
node scripts/scan.mjs --history
node --test test/*.mjs
