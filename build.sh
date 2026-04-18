#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

INPUT="${1:-slides.tex}"
# Aceptar raíz sin extensión (p. ej. LaTeX Workshop pasa %DOC% sin ".tex")
case "$INPUT" in
  *.tex) ;;
  *) INPUT="${INPUT}.tex" ;;
esac

# Ruta relativa al repo (VS Code / LaTeX Workshop suelen pasar ruta absoluta en %DOC_EXT%)
if command -v realpath >/dev/null 2>&1; then
  INPUT="$(realpath --relative-to="$ROOT_DIR" "$INPUT" 2>/dev/null || echo "$INPUT")"
elif [[ "$INPUT" == "$ROOT_DIR"/* ]]; then
  INPUT="${INPUT#"$ROOT_DIR"/}"
fi

# Reflejar la ruta del fuente bajo build/ (p. ej. temas/fuentes/foo.tex → build/temas/fuentes/)
SRC_DIR="$(dirname "$INPUT")"
if [[ "$SRC_DIR" == "." ]]; then
  OUTDIR="${OUTDIR:-build}"
else
  OUTDIR="${OUTDIR:-build/${SRC_DIR}}"
fi

mkdir -p "$OUTDIR"

set +e
TECTONIC_OUT="$(
  tectonic \
    --synctex \
    --keep-logs \
    --keep-intermediates \
    -o "$OUTDIR" \
    "$INPUT" 2>&1
)"
TECTONIC_STATUS=$?
set -e

# Tectonic+Beamer can emit spurious nullfont warnings for frame numbers under xdvipdfmx.
# Filter only those lines while keeping other warnings visible.
printf '%s\n' "$TECTONIC_OUT" \
  | rg -v 'could not represent character "[0-9]+"' \
  | rg -v 'you may need to load the `fontspec` package' \
  | rg -v 'choose a different font that covers the unrepresentable character'

if [[ $TECTONIC_STATUS -ne 0 ]]; then
  exit "$TECTONIC_STATUS"
fi

echo "OK: ${OUTDIR}/$(basename "${INPUT%.tex}.pdf")"

