local lspconfig = require("lspconfig")

lspconfig.clangd.setup({
	cmd = {
		"clangd",
		"--background-index",
		"--clang-tidy",
		"--header-insertion=iwyu",
		"--completion-style=detailed",
		"--function-arg-placeholders",
		"--fallback-style=llvm",
	},
	init_options = {
		usePlaceholders = true,
		completeUnimported = true,
		clangdFileStatus = true
	}
})


vim.keymap.set("n", "<leader>D", vim.lsp.buf.definition, { "Go to definition" })
vim.keymap.set("n", "<leader>H", vim.lsp.buf.hover, { "Hover documentation" })
vim.keymap.set("n", "<leader>R", vim.lsp.buf.rename, { "Rename symbol" })
vim.keymap.set("n", "<leader>A", vim.lsp.buf.code_action, { "Code action" })
