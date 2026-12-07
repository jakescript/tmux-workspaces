#!/usr/bin/env bash
set -euo pipefail

readonly BASE_URL="https://raw.githubusercontent.com/jakescript/tmux-workspaces/main"
readonly BIN_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
readonly SHARE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/ws"

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

download() {
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$1" -o "$2"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$2" "$1"
  else
    die "curl or wget is required"
  fi
}

mkdir -p "$BIN_DIR" "$SHARE_DIR"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

download "$BASE_URL/bin/ws" "$tmp" || die "couldn't download ws from $BASE_URL"
[[ -s "$tmp" ]] || die "downloaded file is empty"
chmod +x "$tmp"
mv "$tmp" "$BIN_DIR/ws"
echo "installed $("$BIN_DIR/ws" version) to $BIN_DIR/ws"

download "$BASE_URL/completions/_ws" "$SHARE_DIR/_ws" &&
  download "$BASE_URL/completions/ws.bash" "$SHARE_DIR/ws.bash" ||
  echo "note: couldn't download shell completions (optional)"

missing=""
for tool in tmux yq fzf; do
  command -v "$tool" >/dev/null 2>&1 || missing+=" $tool"
done
if [[ -n "$missing" ]]; then
  echo
  echo "Still needed:$missing"
  echo "  tmux  https://github.com/tmux/tmux"
  echo "  yq    https://github.com/mikefarah/yq (v4)"
  echo "  fzf   https://github.com/junegunn/fzf (only for the picker)"
fi

case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *)
    echo
    echo "$BIN_DIR is not on your PATH. Add this to your shell config:"
    echo "  export PATH=\"$BIN_DIR:\$PATH\""
    ;;
esac

echo
echo "Tab completion (optional):"
case ${SHELL##*/} in
  zsh) echo "  add to ~/.zshrc, before compinit:  fpath=($SHARE_DIR \$fpath)" ;;
  bash) echo "  add to ~/.bashrc:  source $SHARE_DIR/ws.bash" ;;
  *) echo "  zsh: fpath=($SHARE_DIR \$fpath)   bash: source $SHARE_DIR/ws.bash" ;;
esac

echo
echo "Get started: ws new"
