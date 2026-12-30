#!/usr/bin/env bash

# Fail fast, fail early, fail loud.
set -euo pipefail

workspace_dir="$PWD"

echo "==> Upgrading OS packages"
sudo apt-get update
sudo apt-get upgrade --yes

echo "==> Installing required packages and useful development tools"
sudo apt-get install --yes file python3-full ripgrep starship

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
