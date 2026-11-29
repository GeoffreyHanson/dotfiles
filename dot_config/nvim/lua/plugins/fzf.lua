return {
  spec = "https://github.com/ibhagwan/fzf-lua",
  setup = function()
    local fzf = require("fzf-lua")
    local map = vim.keymap.set

    fzf.setup({ "default" })

    map("n", "<leader><space>", fzf.files, { desc = "Find Files" })
    map("n", "<leader>/", fzf.live_grep, { desc = "Grep" })
    map("n", "<leader>,", fzf.buffers, { desc = "Buffers" })
    map("n", "<leader>:", fzf.command_history, { desc = "Command History" })

    map("n", "<leader>fb", fzf.buffers, { desc = "Buffers" })
    map("n", "<leader>fB", function()
      fzf.buffers({ show_unlisted = true })
    end, { desc = "Buffers (all)" })
    map("n", "<leader>ff", fzf.files, { desc = "Find Files" })
    map("n", "<leader>fF", function()
      fzf.files({ cwd = vim.fn.getcwd() })
    end, { desc = "Find Files (cwd)" })
    map("n", "<leader>fg", fzf.git_files, { desc = "Find Files (git-files)" })
    map("n", "<leader>fr", fzf.oldfiles, { desc = "Recent" })

    map("n", "<leader>sb", fzf.blines, { desc = "Buffer Lines" })
    map("n", "<leader>sB", fzf.grep_curbuf, { desc = "Grep Open Buffers" })
    map("n", "<leader>sg", fzf.live_grep, { desc = "Grep" })
    map("n", "<leader>sh", fzf.help_tags, { desc = "Help Pages" })
    map("n", "<leader>sk", fzf.keymaps, { desc = "Keymaps" })
    map("n", "<leader>sd", fzf.diagnostics_workspace, { desc = "Diagnostics" })
    map("n", "<leader>sD", fzf.diagnostics_document, { desc = "Buffer Diagnostics" })
    map("n", "<leader>sR", fzf.resume, { desc = "Resume" })
    map("n", "<leader>s/", fzf.search_history, { desc = "Search History" })
    map("n", '<leader>s"', fzf.registers, { desc = "Registers" })

    map("n", "<leader>gs", fzf.git_status, { desc = "Git Status" })
    map("n", "<leader>gd", fzf.git_diff, { desc = "Git Diff" })
    map("n", "<leader>uC", fzf.colorschemes, { desc = "Colorschemes" })
  end,
}
