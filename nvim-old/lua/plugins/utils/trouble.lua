vim.pack.add({
	{ src = "https://github.com/folke/trouble.nvim", name = "trouble" },
})

require("trouble").setup({
	opts = {},
	cmd = "Trouble",
})
