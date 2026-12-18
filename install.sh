#!/bin/sh
# Bootstrap entry point for tools that clone this repo and run an install
# script, such as `coder dotfiles` (Coder's dotfiles module) and GitHub
# Codespaces. It installs chezmoi if needed and applies this checkout as the
# chezmoi source. On a machine where you run chezmoi yourself, use
# `chezmoi init --apply <repo>` instead; this file is not applied to $HOME.
set -e

script_dir="$(cd -P -- "$(dirname -- "$0")" && pwd -P)"

if command -v chezmoi >/dev/null 2>&1; then
  chezmoi=chezmoi
else
  bin_dir="$HOME/.local/bin"
  chezmoi="$bin_dir/chezmoi"
  if command -v curl >/dev/null 2>&1; then
    sh -c "$(curl -fsSL https://get.chezmoi.io)" -- -b "$bin_dir"
  elif command -v wget >/dev/null 2>&1; then
    sh -c "$(wget -qO- https://get.chezmoi.io)" -- -b "$bin_dir"
  else
    echo "install.sh: chezmoi is not installed and neither curl nor wget is available" >&2
    exit 1
  fi
fi

exec "$chezmoi" init --apply --source="$script_dir"
