return {
  "echasnovski/mini.statusline",
  version = false,
  config = function()
    local statusline = require("mini.statusline")

    local function get_mode_letter()
      local mode_map = {
        ["n"] = "N",
        ["i"] = "I",
        ["v"] = "V",
        ["V"] = "V",
        ["\22"] = "V",
        R = "R",
        c = "C",
        s = "S",
        S = "S",
        ["\19"] = "S",
        t = "T",
      }
      return mode_map[vim.fn.mode()] or "?"
    end

    local mode_colors = {
      n = "#8b5fbf",  -- Normal: purple
      i = "#7aa2f7",  -- Insert: blue
      v = "#a78bfa",  -- Visual: light purple
      V = "#a78bfa",
      ["\22"] = "#a78bfa",
      R = "#f7768e",  -- Replace: red
      c = "#e0af68",  -- Command: yellow
      s = "#9ece6a",  -- Select: green
      S = "#9ece6a",
      ["\19"] = "#9ece6a",
      t = "#4fd6be",  -- Terminal: teal
    }

    statusline.setup({
      use_icons = true,
      content = {
        active = function()
          local mode = vim.fn.mode()
          local mode_letter = get_mode_letter()
          local mode_bg = mode_colors[mode] or "#8b5fbf"

          -- Update mode highlight dynamically
          vim.api.nvim_set_hl(0, "MiniStatuslineMode", { fg = "#1e1e2e", bg = mode_bg, bold = true })
          vim.api.nvim_set_hl(0, "MiniStatuslineFilename", { fg = mode_bg, bg = "#1e1e2e" })

          local filetype_icon, filetype_hl = MiniStatusline.section_fileinfo({ trunc_width = 120 })
          local filename = vim.fn.expand("%:t") ~= "" and vim.fn.expand("%:t") or "[No Name]"
          local modified = vim.bo.modified and " •" or ""
          local readonly = vim.bo.readonly and " 🔒" or ""

          local search = MiniStatusline.section_searchcount({ trunc_width = 75 })
          local lsp = MiniStatusline.section_lsp({ trunc_width = 75 })
          local location = MiniStatusline.section_location({ trunc_width = 75 })

          return MiniStatusline.combine_groups({
            { hl = "MiniStatuslineMode", strings = { " " .. mode_letter .. " " } },
            { hl = "MiniStatuslineFilename", strings = { filetype_icon .. " " .. filename .. modified .. readonly } },
            "%<",
            "%=",
            { hl = "MiniStatuslineDevinfo", strings = { search } },
            { hl = "MiniStatuslineDevinfo", strings = { lsp } },
            { hl = "MiniStatuslineLocation", strings = { location } },
          })
        end,
        inactive = function()
          local filename = vim.fn.expand("%:t") ~= "" and vim.fn.expand("%:t") or "[No Name]"
          return MiniStatusline.combine_groups({
            { hl = "MiniStatuslineFilename", strings = { filename } },
          })
        end,
      },
    })

    -- Static highlights for other sections
    local fg = "#cdd6f4"
    local bg = "#1e1e2e"
    vim.api.nvim_set_hl(0, "MiniStatusline", { fg = fg, bg = bg })
    vim.api.nvim_set_hl(0, "MiniStatuslineDevinfo", { fg = "#7aa2f7", bg = bg })
    vim.api.nvim_set_hl(0, "MiniStatuslineLocation", { fg = "#8b5fbf", bg = bg, bold = true })
  end,
}

