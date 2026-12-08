require("bailey")

vim.lsp.enable('clangd')
vim.keymap.set("n", "<leader>D", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>H", function() vim.lsp.buf.hover({ border = 'single' }) end, { desc = "Hover documentation" })
vim.keymap.set("n", "<leader>R", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set("n", "<leader>A", vim.lsp.buf.code_action, { desc = "Code action" })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format file" })

vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.colorcolumn = "80,120"

local modes = { "n", "i", "v", "x" }
local keys = { "<Up>", "<Down>", "<Left>", "<Right>" }

for _, mode in ipairs(modes) do
	for _, key in ipairs(keys) do
		vim.keymap.set(mode, key, "<nop>", { remap = false })
	end
end
