vim.pack.add({
	{ src = "https://github.com/nvim-telescope/telescope.nvim", name = "telescope" },
	{ src = "https://github.com/nvim-lua/plenary.nvim", name = "plenary" },
	{ src = "https://github.com/nvim-telescope/telescope-symbols.nvim", name = "telescope-symbols" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim", name = "telescope-ui-select" },
	{ src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim", name = "telescope-fzf" },
	{ src = "https://github.com/nvim-telescope/telescope-file-browser.nvim", name = "telescope-file-browser" },
	{ src = "https://github.com/2kabhishek/nerdy.nvim", name = "telescope-nerdy" },
})
local function custom_theme()
local custom = {}
function custom.layout(opts)
	return vim.tbl_deep_extend("force", {
		previewer = true,
		layout_strategy = "horizontal",
		sorting_strategy = "ascending",
		layout_config = {
			horizontal = {
				prompt_position = "top",
				preview_width = 0.5,
			},
			width = function(_, max_columns, _)
				if max_columns < 120 then
					return math.floor(max_columns * 0.95)
				elseif max_columns < 200 then
					return math.floor(max_columns * 0.85)
				else
					return math.min(math.floor(max_columns * 0.70), 220)
				end
			end,
			height = function(_, _, max_lines)
				if max_lines < 30 then
					return max_lines - 2
				else
					return math.min(math.floor(max_lines * 0.80), 50)
				end
			end,
			preview_cutoff = 80,
		},
		border = true,
		borderchars = {
			prompt = { "─", "│", " ", "│", "╭", "╮", "│", "│" },
			results = { "─", "│", "─", "│", "├", "┤", "╯", "╰" },
			preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
		},
	}, opts or {})
end

return custom
end

vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#89b4fa" })

local actions = require("telescope.actions")
local theme = custom_theme()

require("telescope").setup({
	defaults = {
		file_ignore_patterns = { ".git/", "%.csv", ".venv", ".node_modules", "node_modules", ".svelte-kit", ".vscode" },
	},
	pickers = {
		buffers = {
			show_all_buffers = true,
			mappings = {
				i = {
					["<CR>"] = actions.select_drop,
				},
				n = {
					["<CR>"] = actions.select_drop,
					["d"] = actions.delete_buffer,
				},
			},
		},
		find_files = {
			show_all_buffers = true,
			mappings = {
				i = {
					["<CR>"] = actions.select_drop,
				},
				n = {
					["<CR>"] = actions.select_drop,
				},
			},
		},
		live_grep = {
			additional_args = function()
				return { "--hidden" }
			end,
		},
	},
	extensions = {
		file_browser = vim.tbl_deep_extend("force", theme.layout(), {
			theme = "ivy",
			initial_mode = "normal",
			hijack_netrw = true,
			grouped = true,
			collapse_dirs = true,
		}),
		["ui-select"] = {
			require("telescope.themes").get_dropdown({
				initial_mode = "normal",
			}),
		},
	},
})

require("telescope").load_extension("file_browser")
require("telescope").load_extension("ui-select")
require("telescope").load_extension("nerdy")
