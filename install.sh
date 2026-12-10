#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIST_THEMES="$REPO_DIR/dist/themes"
DIST_PALETTES="$REPO_DIR/dist/palettes"

ALL_FLAVORS=(rose-pine rose-pine-moon rose-pine-dawn)
SELECTED_FLAVORS=()
DEST_BASE="${XDG_DATA_HOME:-$HOME/.local/share}/lxqt"
REMOVE=false

usage() {
  cat <<EOF
Usage: ./install.sh [OPTIONS]

Install Rosé Pine themes and palettes for LXQt.

Options:
  -f, --flavor <name>   Install specific flavor(s): main, moon, dawn, or all (default: all)
                        Can be passed multiple times (e.g. -f main -f dawn)
  -g, --global          Install system-wide to /usr/share/lxqt (requires sudo)
  -d, --dest <dir>      Install to a custom base directory (default: ~/.local/share/lxqt)
  -r, --remove          Uninstall selected flavor(s) instead of installing
  -h, --help            Show this help message

Examples:
  ./install.sh                  # Install all flavors for current user
  ./install.sh -f moon          # Install only Rosé Pine Moon
  sudo ./install.sh -g          # Install all flavors system-wide
  ./install.sh -r               # Uninstall all flavors for current user
EOF
}

map_flavor() {
  case "${1,,}" in
    main|rose-pine)      echo "rose-pine" ;;
    moon|rose-pine-moon) echo "rose-pine-moon" ;;
    dawn|rose-pine-dawn) echo "rose-pine-dawn" ;;
    all)                 echo "all" ;;
    *)
      echo "Error: Unknown flavor '$1'. Use: main, moon, dawn, or all." >&2
      exit 1
      ;;
  esac
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--flavor)
      [[ $# -lt 2 ]] && { echo "Error: $1 requires an argument." >&2; exit 1; }
      mapped="$(map_flavor "$2")"
      if [[ "$mapped" == "all" ]]; then
        SELECTED_FLAVORS=("${ALL_FLAVORS[@]}")
      else
        SELECTED_FLAVORS+=("$mapped")
      fi
      shift 2
      ;;
    -g|--global)
      DEST_BASE="/usr/share/lxqt"
      shift
      ;;
    -d|--dest)
      [[ $# -lt 2 ]] && { echo "Error: $1 requires a directory path." >&2; exit 1; }
      DEST_BASE="$2"
      shift 2
      ;;
    -r|--remove|--uninstall)
      REMOVE=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      usage
      exit 1
      ;;
  esac
done

# Default to all flavors if none specified
if [[ ${#SELECTED_FLAVORS[@]} -eq 0 ]]; then
  SELECTED_FLAVORS=("${ALL_FLAVORS[@]}")
fi

THEME_DIR="$DEST_BASE/themes"
PALETTE_DIR="$DEST_BASE/palettes"

if [[ "$REMOVE" == true ]]; then
  for flavor in "${SELECTED_FLAVORS[@]}"; do
    palette_name="${flavor^}"
    rm -rf "$THEME_DIR/$flavor"
    rm -f "$PALETTE_DIR/$palette_name" "$PALETTE_DIR/$flavor"
    echo "Removed $flavor from $DEST_BASE"
  done
  exit 0
fi

# Build dist/ automatically if missing
if [[ ! -d "$DIST_THEMES" || ! -d "$DIST_PALETTES" ]]; then
  if [[ -x "$REPO_DIR/build.sh" ]]; then
    echo "dist/ not found — running build.sh..."
    "$REPO_DIR/build.sh"
  else
    echo "Error: dist/ not found and build.sh is not executable." >&2
    exit 1
  fi
fi

mkdir -p "$THEME_DIR" "$PALETTE_DIR"

for flavor in "${SELECTED_FLAVORS[@]}"; do
  palette_name="${flavor^}"
  rm -rf "$THEME_DIR/$flavor"
  cp -r "$DIST_THEMES/$flavor" "$THEME_DIR/$flavor"
  cp "$DIST_PALETTES/$palette_name" "$PALETTE_DIR/$palette_name"
  rm -f "$PALETTE_DIR/$flavor"
  echo "Installed $flavor -> $DEST_BASE"
done

echo ""
echo "Done! Open LXQt Configuration Center -> Appearance to apply your theme and palette."