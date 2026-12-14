-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "No"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "No"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "No"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "No"<CR>')

-- Open filebrowser
vim.keymap.set(
	{ "n", "i", "v", "x", "t", "c" },
	"<C-e>",
	"<Esc><cmd>Telescope file_browser path=%:p:h select_buffer=true<CR>"
)

vim.keymap.set("n", "<leader>nt", "<cmd>tabnew<CR>")

-- Open terminal in new tab
vim.keymap.set("n", "<leader>tk", function()
	vim.cmd.tabnew()
	vim.cmd.term()
	vim.cmd.startinsert()
end)

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op()
	end,
})
