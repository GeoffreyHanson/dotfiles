local languages = {
  "bash",
  "css",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "nix",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
}

return {
  spec = {
    "https://github.com/neovim-treesitter/treesitter-parser-registry",
    "https://github.com/nvim-treesitter/nvim-treesitter",
  },
  setup = function()
    require("nvim-treesitter").install(languages)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = languages,
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
}
