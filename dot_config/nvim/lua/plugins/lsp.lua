return {
	spec = "https://github.com/neovim/nvim-lspconfig",
	setup = function()
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
				},
			},
		})

		vim.lsp.enable({
			"nil_ls",
			"lua_ls",
			"pyright",
			"ruff",
			"marksman",
			"jsonls",
			"yamlls",
		})

		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(event)
				local map = vim.keymap.set
				local opts = { buffer = event.buf }
				local fzf = require("fzf-lua")

				map("n", "gd", fzf.lsp_definitions, vim.tbl_extend("force", opts, { desc = "Goto Definition" }))
				map("n", "gr", fzf.lsp_references, vim.tbl_extend("force", opts, { desc = "Goto References" }))
				map("n", "gI", fzf.lsp_implementations, vim.tbl_extend("force", opts, { desc = "Goto Implementation" }))
				map("n", "gy", fzf.lsp_typedefs, vim.tbl_extend("force", opts, { desc = "Goto Type Definition" }))
				map(
					"n",
					"<leader>ss",
					fzf.lsp_document_symbols,
					vim.tbl_extend("force", opts, { desc = "LSP Symbols" })
				)
				map(
					"n",
					"<leader>sS",
					fzf.lsp_workspace_symbols,
					vim.tbl_extend("force", opts, { desc = "LSP Workspace Symbols" })
				)
				map("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Goto Declaration" }))
				map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover" }))
				map("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code Action" }))
				map("n", "<leader>cr", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename" }))
			end,
		})
	end,
}
