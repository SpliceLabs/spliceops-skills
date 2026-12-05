#!/usr/bin/env bash
# Copy each skill published at https://www.spliceops.ai/.well-known/agent-skills/ into skills/<name>/SKILL.md,
# after checking its bytes against the sha256 digest in the site's index. Fails closed on any mismatch.
set -euo pipefail

SITE="${SITE:-https://www.spliceops.ai}"
INDEX_URL="$SITE/.well-known/agent-skills/index.json"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

curl -fsS "$INDEX_URL" -o "$WORK/index.json"
jq -e '.skills | type == "array" and length > 0' "$WORK/index.json" >/dev/null

jq -r '.skills[] | select(.type == "skill-md") | [.name, .url, .digest] | @tsv' "$WORK/index.json" >"$WORK/skills.tsv"

while IFS=$'\t' read -r name url digest; do
  case "$name" in '' | *[!a-z0-9-]*) echo "::error::unsafe skill name: $name" >&2; exit 1 ;; esac
  case "$url" in "$SITE"/.well-known/agent-skills/*) ;; *) echo "::error::skill $name is not served from $SITE" >&2; exit 1 ;; esac
  case "$digest" in sha256:*) ;; *) echo "::error::skill $name has no sha256 digest" >&2; exit 1 ;; esac
  curl -fsS "$url" -o "$WORK/$name.md"
  actual="sha256:$(sha256sum "$WORK/$name.md" | cut -d' ' -f1)"
  if [ "$actual" != "$digest" ]; then
    echo "::error::digest mismatch for $name: index says $digest, served bytes are $actual" >&2
    exit 1
  fi
  mkdir -p "skills/$name"
  mv "$WORK/$name.md" "skills/$name/SKILL.md"
  echo "synced $name ($digest)"
done <"$WORK/skills.tsv"
