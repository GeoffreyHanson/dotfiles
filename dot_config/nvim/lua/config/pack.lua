local plugins = require("plugins")

plugins.preload()

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(event)
    if event.data.spec.name ~= "nvim-treesitter" or event.data.kind == "delete" then
      return
    end

    vim.schedule(function()
      vim.cmd.packadd("nvim-treesitter")
      vim.cmd("TSUpdate")
    end)
  end,
})

vim.pack.add(plugins.specs(), { confirm = false, load = true })
plugins.setup()
