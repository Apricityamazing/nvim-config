vim.pack.add({
	{ src = "https://github.com/nvim-lualine/lualine.nvim", name = "lualine" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons", name = "devicons" },
})

require("lualine").setup({
	options = {
		theme = "everforest",
	},
})
