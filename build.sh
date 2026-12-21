#!/bin/sh
# Build main.pdf and refresh preview.png (macOS / Linux).
# Usage:  ./build.sh

set -e
cd "$(dirname "$0")"

if ! command -v pdflatex > /dev/null 2>&1; then
    echo "pdflatex was not found, so LaTeX is not installed (or not on PATH yet)."
    echo "macOS: install MacTeX (https://tug.org/mactex/). Ubuntu/Debian:"
    echo "  sudo apt install texlive-latex-extra texlive-fonts-extra"
    echo "No install wanted? Use Overleaf instead (see README)."
    exit 1
fi

echo "Compiling main.tex..."
if ! pdflatex -interaction=nonstopmode -halt-on-error main.tex > /dev/null; then
    echo "LaTeX error. Last lines of main.log:"
    tail -n 25 main.log
    exit 1
fi

if command -v pdftoppm > /dev/null 2>&1; then
    echo "Updating preview.png..."
    pdftoppm -png -r 150 -singlefile main.pdf preview
    echo "Done: main.pdf and preview.png"
else
    echo "Warning: pdftoppm not found, preview.png was not updated." \
         "Install Poppler (macOS: brew install poppler, Ubuntu: sudo apt install poppler-utils)."
    echo "Done: main.pdf"
fi

