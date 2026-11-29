return {
  spec = "https://github.com/dkarter/bullets.vim",
  preload = function()
    vim.g.bullets_enabled_file_types = { "markdown", "text", "gitcommit" }
  end,
}
