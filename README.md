# Neovim Custom Setup

A minimal, fast, and modern Neovim configuration with a dark theme, transparent background, and enhanced usability.

## Features

* **Dark color scheme**: `desert` colorscheme with transparent background.
* **Mini statusline**:

  * Mode indicator with dynamic background color based on Vim mode.
  * File name displayed next to the mode indicator.
  * Other info (search count, LSP, cursor location) on the right.
  * Dynamic foreground color for filename to match mode.
* **Keymaps**:

  * Improved navigation (`j/k` for wrapped lines, centered search, scroll, resize, buffer/tab management).
  * Visual block manipulation and line movement.
  * Safe delete and paste behavior.
  * Suda integration for saving files with root privileges.
* **Plugins**:

  * `lazy.nvim` for plugin management.
  * `mini.files`, `mini.statusline`, `leap.nvim`, `which-key.nvim`, `noice.nvim` for UI enhancements.
  * `vim-suda`, `vim-surround`, `vim-visual-multi`, `ultimate-autopair.nvim` for workflow improvements.
* **Performance**:

  * Disabled built-in plugins that are not needed for speed.
  * Tree-sitter optional and can be disabled for performance.
* **Undo & History**:

  * Persistent undo enabled.
  * Incremental command preview enabled.

---

## Installation

### Ubuntu

```bash
git clone https://github.com/Katestheimeno/nvim_minimal.git
./install.sh # if there is a permission issue run: chmod +x install.sh
```

---

## Configuration Overview

* **`init.lua`**: Core Neovim options, keymaps, and plugin loader.
* **`lua/plugins/mini-statusline.lua`**: Custom mini.statusline with dynamic mode indicator colors and file info.
* **Other Lua configs**:

  * `config/options.lua`: Editor options.
  * `config/keymaps.lua`: Custom keybindings.
  * `config/autocmd.lua`: Auto commands for yanking, cursor restore, etc.
  * `config/lazy.lua`: Plugin setup with lazy.nvim.

---

## Usage

* Start Neovim: `nvim`
* Key bindings:

  * `<leader>e` : Open mini.files for the current file directory.
  * `<leader>E` : Open mini.files at current working directory.
  * `<leader>sw` : Save file with sudo.
  * Navigation, split, resize, buffer/tab management, visual mode improvements, and more are all preconfigured.

---

## Highlights

* **Dynamic mode colors**:

  * Normal: Purple
  * Insert: Blue
  * Visual: Light Purple
  * Replace: Red
  * Command: Yellow
  * Select: Green
  * Terminal: Teal
* **Transparent background** for both normal and floating windows.
* **Enhanced UI notifications** with `noice.nvim`.
* **Plugin lazy-loading** for performance.

---

This README provides a clean overview for your setup, installation steps, key features, and usage instructions.
