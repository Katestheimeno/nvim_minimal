#!/usr/bin/env bash

set -e

# Check if the OS is Ubuntu
if [ -f /etc/os-release ]; then
    . /etc/os-release
    if [[ "$ID" != "ubuntu" ]]; then
        echo "This script only supports Ubuntu. Exiting..."
        exit 0
    fi
else
    echo "Cannot detect OS. Exiting..."
    exit 0
fi

echo "Detected Ubuntu. Installing Neovim..."

# Install Neovim from the unstable PPA
sudo add-apt-repository ppa:neovim-ppa/unstable -y
sudo apt update
sudo apt install neovim -y

# Paths
SOURCE_DIR="$(pwd)"
NVIM_CONFIG_DIR="$HOME/.config/nvim"
BACKUP_DIR="$HOME/.config/nvim.bak"

# Backup existing configuration if it exists
if [ -d "$NVIM_CONFIG_DIR" ]; then
  echo "Backing up existing Neovim configuration to $BACKUP_DIR..."
  if [ -d "$BACKUP_DIR" ]; then
    TIMESTAMP=$(date "+%Y%m%d%H%M%S")
    BACKUP_DIR="${BACKUP_DIR}_$TIMESTAMP"
  fi
  mv "$NVIM_CONFIG_DIR" "$BACKUP_DIR"
fi

# Copy new configuration
echo "Installing new Neovim configuration from $SOURCE_DIR..."
mkdir -p "$NVIM_CONFIG_DIR"
cp -r "$SOURCE_DIR"/* "$NVIM_CONFIG_DIR"

echo "Neovim installation and configuration complete!"
