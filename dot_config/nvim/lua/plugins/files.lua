return {
	{
		"nvim-mini/mini.files",
		version = "*",
		lazy = false,
		opts = { options = { use_as_default_explorer = true } },
		keys = {
			{
				"<leader>e",
				function()
					require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
				end,
				desc = "Explorer (file directory)",
			},
			{
				"<leader>E",
				function()
					require("mini.files").open(vim.fn.getcwd(), true)
				end,
				desc = "Explorer (cwd)",
			},
		},
	},
}
