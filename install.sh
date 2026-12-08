#!/usr/bin/env sh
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

# --- Check if running as root ---
if [ "$(id -u)" -eq 0 ]; then
  echo "⚠️  Please don't run this script as root. Exiting..."
  exit 1
fi

# --- Helper for running commands with sudo if needed ---
run_cmd() {
  if command -v sudo >/dev/null 2>&1; then
    sudo "$@"
  else
    "$@"
  fi
}

# --- Install Neovim ---
install_neovim() {
  # Ensure common user/custom binary paths are checked in non-interactive sh
  export PATH="$HOME/.local/bin:/usr/local/bin:/opt/nvim/bin:/opt/nvim-linux64/bin:$PATH"

  if command -v nvim >/dev/null 2>&1; then
    echo "✅ Neovim is already installed ($(nvim --version | head -n 1)). Skipping installation..."
    return 0
  fi

  if [ "$OS" = "ubuntu" ] || [ "$OS" = "debian" ]; then
    echo "🐧 Ubuntu/Debian detected. Installing Neovim via apt..."
    run_cmd apt update -y
    run_cmd apt install -y software-properties-common
    run_cmd add-apt-repository -y ppa:neovim-ppa/unstable
    run_cmd apt update -y
    run_cmd apt install -y neovim git
  else
    echo "⚠️  Non-Ubuntu/Debian system detected ($OS). Attempting AppImage install..."
    mkdir -p "$BIN_DIR"
    curl -L "$APPIMAGE_URL" -o "$BIN_DIR/nvim"
    chmod u+x "$BIN_DIR/nvim"
    
    if ! echo "$PATH" | grep -q "$HOME/.local/bin"; then
      if [ -f "$HOME/.bashrc" ]; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
      elif [ -f "$HOME/.profile" ]; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.profile"
      else
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
      fi
      export PATH="$HOME/.local/bin:$PATH"
    fi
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
  if ! command -v git >/dev/null 2>&1; then
    echo "❌ Error: git is required to clone the configuration but is not installed."
    exit 1
  fi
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
  nvim_version=$(nvim --version 2>/dev/null | head -n 1 || echo "Neovim")
  echo "✅ Ready: $nvim_version"
  echo "🎉 All done! Run 'nvim' to start Neovim."
}

# --- Run Steps ---
install_neovim
backup_existing_config
clone_repo
install_config
cleanup
verify_install
