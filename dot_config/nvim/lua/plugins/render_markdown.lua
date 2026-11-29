return {
  spec = "https://github.com/MeanderingProgrammer/render-markdown.nvim",
  setup = function()
    require("render-markdown").setup({
      checkbox = {
        enabled = true,
        checked = { scope_highlight = "@markup.strikethrough" },
        unchecked = { scope_highlight = nil },
      },
      heading = { enabled = true },
      pipe_table = { enabled = true },
    })
  end,
}
