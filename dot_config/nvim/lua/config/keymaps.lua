vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

local function diagnostic_goto(next, severity)
  local count = next and 1 or -1

  return function()
    vim.diagnostic.jump({
      count = count,
      severity = severity and vim.diagnostic.severity[severity] or nil,
      float = true,
    })
  end
end

-- Diagnostics
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })

map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })

map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- Splits
map("n", "-", "<cmd>split<cr>", { desc = "Split below" })
map("n", "|", "<cmd>vsplit<cr>", { desc = "Split right" })

-- Buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "[b", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "]b", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bi", function()
  Snacks.bufdelete.invisible()
end, {desc = "Delete Invisible Buffers"})
map("n", "<leader>bd", function()
  Snacks.bufdelete()
end, { desc = "Delete buffer" })
map("n", "<leader>bD", function()
  Snacks.bufdelete({ force = true })
end, { desc = "Delete buffer (force)" })
map("n", "<leader>bo", function()
  Snacks.bufdelete.other()
end, { desc = "Delete other buffers" })

-- Window management
map("n", "<leader>wo", "<cmd>only<cr>", { desc = "Close other windows" })
map("n", "<leader>wq", "<cmd>quit<cr>", { desc = "Quit window" })
map("n", "<leader>wd", "<cmd>close<cr>", { desc = "Delete window" })
map("n", "<leader>ww", "<C-w>w", { desc = "Switch window" })
map("n", "<leader>w<", "<C-w><", { desc = "Decrease window width" })
map("n", "<leader>w>", "<C-w>>", { desc = "Increase window width" })
map("n", "<leader>wx", "<C-w>x", { desc = "Swap with next window" })

map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Tabpages are independent window layouts. Use Snacks to navigate files/buffers.
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
map("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
