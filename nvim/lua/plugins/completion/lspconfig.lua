vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig", name = "lspconfig" },
	{ src = "https://github.com/saghen/blink.cmp", name = "blink.cmp" },
	{ src = "https://github.com/saghen/blink.lib", name = "blink.lib" },
	{ src = "https://github.com/rafamadriz/friendly-snippets", name = "friendly-snippets" },
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			-- Tell the server to let Neovim handle snippet expansion
			completion = {
				callSnippet = "Replace",
			},
			-- Use LuaJIT (which Neovim uses)
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = { "vim" },
			},
		},
	},
})

vim.lsp.enable({
	"lua_ls",
	"rust_analyzer",
	"clangd",
})

local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup()
