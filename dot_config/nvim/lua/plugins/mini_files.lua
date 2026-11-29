return {
  spec = "https://github.com/nvim-mini/mini.files",
  setup = function()
    require("mini.files").setup({ options = { use_as_default_explorer = true } })

    vim.keymap.set("n", "<leader>e", function()
      require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
    end, { desc = "Explorer (file directory)" })
    vim.keymap.set("n", "<leader>E", function()
      require("mini.files").open(vim.fn.getcwd(), true)
    end, { desc = "Explorer (cwd)" })
  end,
}
