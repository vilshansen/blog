#!/usr/bin/env bash
set -euo pipefail

# Gå til mappen hvor selve scriptet ligger (projektroden)
cd "$(dirname "$0")"

if [ -z "${1:-}" ]; then
  echo "Brug: ./post.sh \"Titel på indlæg\""
  exit 1
fi

TITLE="$1"
SLUG=$(echo "$TITLE" \
  | tr '[:upper:]' '[:lower:]' \
  | sed 's/æ/ae/g; s/ø/oe/g; s/å/aa/g' \
  | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')

BUNDLE_PATH="content/posts/${SLUG}/index.md"

hugo new content "$BUNDLE_PATH"

if [ ! -f "$BUNDLE_PATH" ]; then
  echo "Fejl: Hugo oprettede ikke filen $BUNDLE_PATH"
  exit 1
fi

ESCAPED_TITLE=$(printf '%s' "$TITLE" | sed 's/[\\"&]/\\&/g')
sed -i "0,/^title: .*/s//title: \"${ESCAPED_TITLE}\"/" "$BUNDLE_PATH"

echo "Oprettet: $BUNDLE_PATH"

