#!/usr/bin/env bash
set -euo pipefail

version="${1:-}"

if ! [[ "$version" =~ ^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]; then
  echo "❌ '$version' is not a version like 3.0.0 (no leading v)."
  exit 1
fi

if git rev-parse -q --verify "refs/tags/$version" > /dev/null; then
  echo "❌ The tag $version already exists."
  exit 1
fi

latest=$(git tag --list | grep -E '^[0-9]+\.[0-9]+(\.[0-9]+)?$' | sed -E 's/^([0-9]+\.[0-9]+)$/\1.0/' | sort -V | tail -n 1 || true)

if [[ -n "$latest" ]]; then
  newest=$(printf '%s\n%s\n' "$latest" "$version" | sort -V | tail -n 1)

  if [[ "$version" == "$latest" || "$newest" != "$version" ]]; then
    echo "❌ $version is not newer than $latest."
    exit 1
  fi
fi

echo "✅ $version follows ${latest:-no release}."
