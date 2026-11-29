return {
  spec = { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  setup = function()
    vim.cmd.colorscheme("catppuccin")
  end,
}
