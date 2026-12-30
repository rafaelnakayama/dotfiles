#!/usr/bin/env bash
set -euo pipefail

DOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "$(uname -s)" in
  Darwin) OS=macos; VARIANT=/macos ;;
  Linux)  OS=linux; VARIANT= ;;
  *) echo "unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

link() {
  [ -e "$1" ] || return 0
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then mv "$2" "$2.bak"; fi
  ln -sfn "$1" "$2"
  echo "  $2"
}

link "$DOT/git/.gitconfig"           "$HOME/.gitconfig"
link "$DOT/ssh/config"               "$HOME/.ssh/config"
link "$DOT/ghostty/config"           "$HOME/.config/ghostty/config"
link "$DOT/tmux/tmux.conf"           "$HOME/.config/tmux/tmux.conf"
link "$DOT/tmux/plugins"             "$HOME/.config/tmux/plugins"
link "$DOT/starship/starship.toml"   "$HOME/.config/starship.toml"
link "$DOT/nvim"                     "$HOME/.config/nvim"
link "$DOT/ghostty$VARIANT/os.conf"  "$HOME/.config/ghostty/os.conf"
link "$DOT/zsh$VARIANT/.zshrc"       "$HOME/.zshrc"
link "$DOT/zsh$VARIANT/.zprofile"    "$HOME/.zprofile"

if [ "$OS" = linux ]; then
  link "$DOT/misc/xdg/xdg-terminals.list" "$HOME/.config/xdg-terminals.list"
fi

if [ "$OS" = macos ]; then
  link "$DOT/misc/launchd/macos/local.swap-caps-escape.plist" \
       "$HOME/Library/LaunchAgents/local.swap-caps-escape.plist"
fi

if [ "$OS" = macos ]; then
  link "$DOT/misc/skhd/macos/skhdrc" "$HOME/.config/skhd/skhdrc"
  if command -v skhd >/dev/null; then skhd --start-service >/dev/null 2>&1 || true; fi
fi

if [ "$OS" = linux ] && command -v dconf >/dev/null; then
  dconf load /org/gnome/ < "$DOT/misc/gnome/keybindings.dconf"
  echo "  dconf: GNOME keybindings"
fi
