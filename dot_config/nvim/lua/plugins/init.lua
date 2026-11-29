local names = {
  "catppuccin",
  "bullets",
  "fzf",
  "render_markdown",
  "lsp",
  "treesitter",
  "mini_files",
  "mini_pairs",
  "formatting",
  "which_key",
}

local modules = vim.tbl_map(function(name)
  return require("plugins." .. name)
end, names)

local M = {}

function M.preload()
  for _, plugin in ipairs(modules) do
    if plugin.preload then
      plugin.preload()
    end
  end
end

function M.specs()
  local specs = {}
  for _, plugin in ipairs(modules) do
    if type(plugin.spec) == "string" or plugin.spec.src then
      table.insert(specs, plugin.spec)
    else
      vim.list_extend(specs, plugin.spec)
    end
  end
  return specs
end

function M.setup()
  for _, plugin in ipairs(modules) do
    if plugin.setup then
      plugin.setup()
    end
  end
end

return M
