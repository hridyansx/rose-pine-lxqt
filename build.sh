#!/usr/bin/env bash
set -euo pipefail

rm -rf dist
mkdir -p dist/palettes dist/themes/{rose-pine,rose-pine-moon,rose-pine-dawn}

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

# 1. Build palette files -> dist/palettes/{rose-pine,rose-pine-moon,rose-pine-dawn}
bloom build template/palettes/rose-pine -o "$tmp_dir" --skip-readme-update
for variant in rose-pine rose-pine-moon rose-pine-dawn; do
  cp "$tmp_dir/$variant" "dist/palettes/$variant"
done

# 2. Build every theme file individually and restore its original filename & subfolder
while IFS= read -r -d '' src_file; do
  rel_path="${src_file#template/themes/}"
  rel_dir="$(dirname "$rel_path")"
  base_name="$(basename "$rel_path")"
  ext="${base_name##*.}"

  rm -rf "$tmp_dir"/*
  bloom build "$src_file" -o "$tmp_dir" --skip-readme-update

  for variant in rose-pine rose-pine-moon rose-pine-dawn; do
    mkdir -p "dist/themes/$variant/$rel_dir"
    cp "$tmp_dir/$variant.$ext" "dist/themes/$variant/$rel_path"
  done
done < <(find template/themes -type f -print0)

# 3. Copy binary PNGs (if stored in assets/) into each theme variant
if [ -d assets ]; then
  for variant in rose-pine rose-pine-moon rose-pine-dawn; do
    cp -f assets/*.png "dist/themes/$variant/" 2>/dev/null || true
  done
fi