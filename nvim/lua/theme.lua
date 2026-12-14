vim.pack.add({
	{ src = "https://github.com/folke/tokyonight.nvim", name = "tokyonight" },
})

require("tokyonight").setup({
	style = "storm",
	styles = {
		functions = {},
	},
	-- Change the "hint" color to orange and the "error" color to bright red
	on_colors = function(colors)
		colors.hint = colors.orange
		colors.error = "#ff0000"
	end,
})

vim.cmd.colorscheme("tokyonight")
