#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
if [[ $# -eq 1 && $1 == --watch ]]; then
    set -- -pvc -view=none
elif [[ $# -ne 0 ]]; then
    echo "Usage: bash scripts/build_cv.sh [--watch]" >&2
    exit 2
fi

mkdir -p local/cv
exec latexmk -pdf -g -halt-on-error -interaction=nonstopmode \
    -jobname=Lingfei_LU_CV -outdir=local/cv -out2dir=files \
    "$@" _cv/CV_Lingfei_LU_RUC_Nov2026.tex
