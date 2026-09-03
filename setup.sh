#!/usr/bin/env bash
set -e

current_dir="${BASH_SOURCE[0]%/*}"
[[ "$current_dir" == "${BASH_SOURCE[0]}" || "$current_dir" == "." ]] && current_dir="$PWD"

for cmd in git gh; do
    command -v "$cmd" &>/dev/null || echo "Warning: '$cmd' is not installed."
done

mkdir -p "$HOME/.local/bin"
ln -sfnv "$current_dir/mkrepo.sh" "$HOME/.local/bin/mkrepo"

echo "mkrepo setup completed successfully!"
