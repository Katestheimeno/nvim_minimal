return -- lazy.nvim
{
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			event = "VeryLazy",
			opts = {
				stages = "fade_in_slide_out",
				max_width = 50,
				timeout = 5000,
				render = "wrapped-compact",
				top_down = true,
				background_colour = "#2d1b69",
				animate = true,
				icons = {
					DEBUG = "󱐌",
					WARN = "",
					ERROR = "",
					TRACE = "󱑽",
					INFO = "",
				},
			},
			config = function(_, opts)
				require("notify").setup(opts)
				vim.notify = require("notify")

				-- Purple color scheme for notifications
				local purple = "#8b5fbf"
				local blue = "#7aa2f7"
				local yellow = "#e0af68"
				local red = "#f7768e"

				-- Debug notifications (purple)
				vim.api.nvim_set_hl(0, "NotifyDEBUGBorder", { fg = purple })
				vim.api.nvim_set_hl(0, "NotifyDEBUGIcon", { fg = purple })
				vim.api.nvim_set_hl(0, "NotifyDEBUGTitle", { fg = purple })
				vim.api.nvim_set_hl(0, "NotifyDEBUGText", { fg = purple })

				-- Info notifications (blue)
				vim.api.nvim_set_hl(0, "NotifyINFOBorder", { fg = blue })
				vim.api.nvim_set_hl(0, "NotifyINFOIcon", { fg = blue })
				vim.api.nvim_set_hl(0, "NotifyINFOTitle", { fg = blue })
				vim.api.nvim_set_hl(0, "NotifyINFOText", { fg = blue })

				-- Warning notifications (yellow)
				vim.api.nvim_set_hl(0, "NotifyWARNBorder", { fg = yellow })
				vim.api.nvim_set_hl(0, "NotifyWARNIcon", { fg = yellow })
				vim.api.nvim_set_hl(0, "NotifyWARNTitle", { fg = yellow })
				vim.api.nvim_set_hl(0, "NotifyWARNText", { fg = yellow })

				-- Error notifications (red)
				vim.api.nvim_set_hl(0, "NotifyERRORBorder", { fg = red })
				vim.api.nvim_set_hl(0, "NotifyERRORIcon", { fg = red })
				vim.api.nvim_set_hl(0, "NotifyERRORTitle", { fg = red })
				vim.api.nvim_set_hl(0, "NotifyERRORText", { fg = red })

				-- Dismiss notifications keybind
				vim.keymap.set("n", "<leader>nd", function()
					require("notify").dismiss()
				end, { desc = "Dismiss notifications" })
			end
		},
	},
	opts = {
		cmdline = {
			enabled = true,
			view = "cmdline",
			format = {
				cmdline = { title = "", icon = "   ", highlight = "NoiceCmdlineIcon" },
				lua = { icon = "   ", highlight = "NoiceCmdlineLua" },
				shell = { title = "Sh", icon = "  ", highlight = "NoiceCmdlineShell" },
				search_down = { icon = "󰶚  ", highlight = "NoiceCmdlineSearch" },
				search_up = { icon = "󰶚  ", highlight = "NoiceCmdlineSearch" },
				filter = { title = "", icon = "  ", highlight = "NoiceCmdlineFilter" },
				help = { icon = "  ", highlight = "NoiceCmdlineHelp" },
			}
		},
		messages = {
			enabled = true,
			view = "notify",
		},
		popupmenu = {
			enabled = true,
			backend = "nui",
			win_options = {
				winblend = 10,
				winhighlight = "Normal:Normal,FloatBorder:FloatBorder",
			},
		},
		history = {
			view = "popup",
			opts = { enter = true, format = "details" },
		},
		views = {
			cmdline = {
				border = {
					style = "rounded",
					padding = { 1, 1 },
				},
				position = {
					row = "90%",
					col = "50%",
				},
				size = {
					width = "60%",
					height = "auto",
				},
				win_options = {
					winblend = 10,
				},
			},
			popupmenu = {
				relative = "editor",
				position = {
					row = "70%",
					col = "50%",
				},
				size = {
					width = "40%",
					height = "30%",
				},
				border = {
					style = "rounded",
					padding = { 1, 2 },
				},
				win_options = {
					winblend = 10,
				},
			},
		},
		lsp = {
			progress = {
				enabled = true,
				view = "mini",
			},
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
				["cmp.entry.get_documentation"] = true,
			},
		},
		presets = {
			bottom_search = true,
			command_palette = false,
			long_message_to_split = true,
			inc_rename = true,
		},
	},
	config = function(_, opts)
		require("noice").setup(opts)

		-- Purple theme highlights
		vim.api.nvim_set_hl(0, "NoiceCmdlineIcon", { fg = "#8b5fbf", bold = true })
	end,
}
