#!/usr/bin/env bash

# With this transparent encryption the local file is not encrypted, so we need to fail safely in that case

set -euo pipefail

filename="$1"

if output="$(sops -d "$filename" 2>/dev/null)"; then
  echo -n "$output"
else
  cat "$filename"
fi
