return {
  spec = "https://github.com/folke/which-key.nvim",
  setup = function()
    require("which-key").setup({
      preset = "modern",
      spec = {
        { "<leader>f", group = "file/find" },
        { "<leader>s", group = "search" },
        { "<leader>g", group = "git" },
        { "<leader>u", group = "ui" },
        { "<leader><tab>", group = "tabs" },
      },
    })

    vim.keymap.set("n", "<leader>?", function()
      require("which-key").show({ global = false })
    end, { desc = "Buffer Local Keymaps" })
  end,
}
