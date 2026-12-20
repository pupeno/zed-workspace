#!/usr/bin/env bash

# Fail fast, fail early, fail loud.
set -euo pipefail

workspace_dir="$PWD"

echo "==> Upgrading packages"
sudo apt-get update
sudo apt-get upgrade --yes

echo "==> Installing required packages and useful development tools"
sudo apt-get install --yes file python3-full ripgrep starship

echo "==> Configuring Starship"
grep -qxF 'eval "$(starship init bash)"' "$HOME/.bashrc" || echo 'eval "$(starship init bash)"' >> "$HOME/.bashrc"
grep -qxF 'eval "$(starship init zsh)"' "$HOME/.zshrc" || echo 'eval "$(starship init zsh)"' >> "$HOME/.zshrc"
mkdir -p "$HOME/.config"
if [ ! -f "$HOME/.config/starship.toml" ]; then
    cp "$workspace_dir/.devcontainer/starship.toml" "$HOME/.config/starship.toml"
fi

echo "==> Installing Codex and Claude Code"
npm install -g --allow-scripts=@anthropic-ai/claude-code @openai/codex @anthropic-ai/claude-code

cd "$workspace_dir/zed"

echo "==> Installing Zed's build dependencies"
./script/linux
source "$HOME/.cargo/env"

echo "==> Fetching the pinned Rust toolchain"
rustup show

echo "==> Installing Vulkan drivers"
sudo apt-get install -y mesa-vulkan-drivers vulkan-tools

echo "==> Enabling GPU device access"
if [ -e /dev/dri ]; then
  sudo chmod a+rw /dev/dri/* 2>/dev/null || true
fi
