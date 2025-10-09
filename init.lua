-- ~/.config/nvim/init.lua
-- Disable Tree-sitter globally
vim.treesitter = nil
package.loaded["vim.treesitter"] = nil

-- Disable some built-in plugins for speed
for _, plugin in ipairs({
  "gzip", "zip", "zipPlugin", "tar", "tarPlugin", "netrw", "netrwPlugin",
  "netrwSettings", "netrwFileHandlers", "matchit", "matchparen"
}) do
  vim.g["loaded_" .. plugin] = 1
end

-- Minimal syntax highlighting without Tree-sitter
vim.cmd([[syntax enable]])
vim.cmd([[filetype plugin on]])
vim.cmd([[colorscheme desert]])

require("config")

