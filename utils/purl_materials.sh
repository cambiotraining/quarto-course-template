#!/usr/bin/env bash
# Extract R code from materials/*.qmd into course_files/scripts/*.R
# These are the learner-facing scripts (distributed via Dropbox, not tracked in git).
# Usage: bash utils/purl_materials.sh   (can be run from any directory)

set -euo pipefail

# move to project root (parent of utils/) so the script works from anywhere
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -f "_quarto.yml" ]; then
  echo "Error: could not find _quarto.yml in $ROOT. Is utils/ inside the project root?" >&2
  exit 1
fi

OUT_DIR="course_files/scripts"
mkdir -p "$OUT_DIR"

# the output directory is fully generated, so clear it to avoid stale scripts
# from renamed/removed chapters lingering around
# rm -f "$OUT_DIR"/*.R

if ! command -v air >/dev/null 2>&1; then
  echo "Warning: 'air' not found, scripts will not be formatted." >&2
fi

for f in materials/*.qmd; do
  # skip files without executable R chunks
  if ! grep -qF '{r' "$f"; then
    echo "Skipping $f (no R chunks found)"
    continue
  fi

  out="$OUT_DIR/$(basename "${f%.qmd}").R"
  echo "Purling $f -> $out"

  # pass paths as arguments rather than splicing them into the R code
  Rscript -e '
    args <- commandArgs(trailingOnly = TRUE)
    knitr::purl(args[1], output = args[2], documentation = 0, quiet = TRUE)
  ' "$f" "$out"

  if command -v air >/dev/null 2>&1; then
    air format "$out"
  fi
done

echo "Done. Scripts written to $OUT_DIR"