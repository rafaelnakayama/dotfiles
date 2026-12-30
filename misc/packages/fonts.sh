#!/usr/bin/env bash
set -euo pipefail

FONT_DIR="$HOME/.local/share/fonts"
mkdir -p "$FONT_DIR"
for f in ComicMono.ttf ComicMono-Bold.ttf; do
  curl -fsSL -o "$FONT_DIR/$f" "https://dtinth.github.io/comic-mono-font/$f"
done
fc-cache -f "$FONT_DIR"
