#!/usr/bin/env bash
set -e

REPO_URL="https://github.com/Katestheimeno/nvim_minimal.git"
TMP_DIR="$(mktemp -d)"
NVIM_CONFIG_DIR="$HOME/.config/nvim"
BACKUP_DIR="$HOME/.config/nvim.bak"
APPIMAGE_URL="https://github.com/neovim/neovim/releases/download/v0.10.0/nvim.appimage"
BIN_DIR="$HOME/.local/bin"

echo "🌀 Starting Neovim minimal setup installer..."

# --- Detect OS ---
if [ -f /etc/os-release ]; then
  . /etc/os-release
  OS=$ID
else
  OS="unknown"
fi

if [[ "$OS" != "ubuntu" && "$OS" != "debian" ]]; then
  echo "⚠️  Non-Ubuntu system detected ($OS). Will attempt AppImage install..."
  INSTALL_APPIMAGE=true
else
  INSTALL_APPIMAGE=false
fi

# --- Check if running as root ---
if [ "$EUID" -eq 0 ]; then
  echo "⚠️  Please don't run this script as root. Exiting..."
  exit 1
fi

# --- Install dependencies ---
install_dependencies() {
  if $INSTALL_APPIMAGE; then
    echo "⬇️  Installing dependencies (curl, fuse)..."
    sudo apt update -y
    sudo apt install -y curl fuse libfuse2 git
  else
    echo "⬇️  Installing dependencies (git)..."
    sudo apt update -y
    sudo apt install -y git
  fi
}

# --- Install Neovim (AppImage or APT) ---
install_neovim() {
  if $INSTALL_APPIMAGE; then
    echo "⬇️  Installing Neovim AppImage..."
    mkdir -p "$BIN_DIR"
    curl -L "$APPIMAGE_URL" -o "$BIN_DIR/nvim"
    chmod u+x "$BIN_DIR/nvim"
    
    # Ensure .local/bin is in PATH
    if ! echo "$PATH" | grep -q "$HOME/.local/bin"; then
      echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
      export PATH="$HOME/.local/bin:$PATH"
    fi
  else
    echo "⬇️  Installing Neovim via APT..."
    sudo apt install -y software-properties-common
    sudo add-apt-repository -y ppa:neovim-ppa/unstable
    sudo apt update -y
    sudo apt install -y neovim
  fi
  echo "✅ Neovim installed successfully!"
}

# --- Backup existing config ---
backup_existing_config() {
  if [ -d "$NVIM_CONFIG_DIR" ]; then
    echo "📦 Backing up existing Neovim config..."
    if [ -d "$BACKUP_DIR" ]; then
      TIMESTAMP=$(date "+%Y%m%d%H%M%S")
      BACKUP_DIR="${BACKUP_DIR}_${TIMESTAMP}"
    fi
    mv "$NVIM_CONFIG_DIR" "$BACKUP_DIR"
    echo "Backup stored at: $BACKUP_DIR"
  fi
}

# --- Clone config ---
clone_repo() {
  echo "📥 Cloning minimal Neovim setup..."
  git clone --depth=1 "$REPO_URL" "$TMP_DIR"
}

# --- Install config ---
install_config() {
  echo "⚙️  Installing configuration..."
  mkdir -p "$NVIM_CONFIG_DIR"
  cp -r "$TMP_DIR"/* "$NVIM_CONFIG_DIR"
  rm -rf "$NVIM_CONFIG_DIR/.git"
  echo "✅ Configuration installed at $NVIM_CONFIG_DIR"
}

# --- Cleanup ---
cleanup() {
  echo "🧹 Cleaning up temporary files..."
  rm -rf "$TMP_DIR"
}

# --- Verify ---
verify_install() {
  echo "🔍 Verifying installation..."
  nvim_version=$(nvim --version | head -n 1 || true)
  echo "✅ Installed: $nvim_version"
  echo "🎉 All done! Run 'nvim' to start Neovim."
}

# --- Run Steps ---
install_dependencies
install_neovim
backup_existing_config
clone_repo
install_config
cleanup
verify_install
