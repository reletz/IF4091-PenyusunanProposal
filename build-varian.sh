#!/usr/bin/env bash
# Membangun dua PDF dari ProposalTA.tex lewat makro \varian:
#   build/ProposalTA-Bab1-2.pdf    -> Bab I-II
#   build/ProposalTA-Bab1-2-3.pdf  -> Bab I-III (Bab II memuat jembatan ke Bab III)
# Pemakaian: ./build-varian.sh
set -euo pipefail
cd "$(dirname "$0")"
export BIBINPUTS="$PWD:"

build() { # $1 = nilai \varian, $2 = nama berkas keluaran
  mkdir -p "build/$2"
  latexmk -pdf -interaction=nonstopmode -halt-on-error \
    -jobname="$2" -outdir="build/$2" \
    -usepretex="\\def\\varian{$1}" ProposalTA.tex
  cp "build/$2/$2.pdf" "build/$2.pdf"
}

build 12  ProposalTA-Bab1-2
build 123 ProposalTA-Bab1-2-3
echo "Selesai: build/ProposalTA-Bab1-2.pdf dan build/ProposalTA-Bab1-2-3.pdf"
