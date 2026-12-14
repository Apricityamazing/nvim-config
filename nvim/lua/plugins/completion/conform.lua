vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim", name = "conform" },
	{ src = "https://github.com/mfussenegger/nvim-lint", name = "lint" },
})

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		rust = { "rustfmt" },
		c = { "clang_format" },
	},

	formatters = {
		clang_format = {
			prepend_args = { "--style={BasedOnStyle: LLVM, SortIncludes: Never}" },
		},
	},

	format_on_save = true,
	undojoin = true,
})

local lint = require("lint")
-- Auto-run the linter only for the configured filetypes
vim.api.nvim_create_autocmd("BufWritePost", {
	callback = function()
		local ft = vim.bo.filetype
		if lint.linters_by_ft[ft] then
			lint.try_lint()
		end
	end,
})
