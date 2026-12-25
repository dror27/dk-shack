#!/bin/bash
# Build the Docker image, then generate all three books (en, he, ts).
# PDFs and .tex files are written to <repo root>/out
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
OUT="${OUT:-$REPO/out}"

docker build -t make-book "$HERE"
mkdir -p "$OUT"

for mode in en he ts; do
    echo "=== Building: $mode ==="
    docker run --rm -v "$REPO":/work -v "$OUT":/out make-book "$mode"
done

echo "Done. Output in $OUT:"
ls -1 "$OUT"
