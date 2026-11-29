local map = vim.keymap.set

local function delete_buffers(buffers, force)
	for _, buffer in ipairs(buffers) do
		if vim.api.nvim_buf_is_valid(buffer) and vim.bo[buffer].buflisted then
			vim.api.nvim_buf_delete(buffer, { force = force })
		end
	end
end

local function open_lazygit(cwd)
	local width = math.floor(vim.o.columns * 0.9)
	local height = math.floor(vim.o.lines * 0.9)
	local buffer = vim.api.nvim_create_buf(false, true)

	local window = vim.api.nvim_open_win(buffer, true, {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((vim.o.columns - width) / 2),
		row = math.floor((vim.o.lines - height) / 2),
		style = "minimal",
		border = "rounded",
		title = " Lazygit ",
	})

	vim.bo[buffer].bufhidden = "wipe"

	vim.fn.termopen({ "lazygit" }, {
		cwd = cwd,
		on_exit = function()
			vim.schedule(function()
				if vim.api.nvim_win_is_valid(window) then
					vim.api.nvim_win_close(window, true)
				end
			end)
		end,
	})
	vim.cmd.startinsert()
end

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
	local visible = {}
	for _, window in ipairs(vim.api.nvim_list_wins()) do
		visible[vim.api.nvim_win_get_buf(window)] = true
	end
	local buffers = vim.tbl_filter(function(buffer)
		return vim.bo[buffer].buflisted and not visible[buffer]
	end, vim.api.nvim_list_bufs())
	delete_buffers(buffers, false)
end, { desc = "Delete Invisible Buffers" })

map("n", "<leader>bd", function()
	delete_buffers({ vim.api.nvim_get_current_buf() }, false)
end, { desc = "Delete buffer" })

map("n", "<leader>bD", function()
	delete_buffers({ vim.api.nvim_get_current_buf() }, true)
end, { desc = "Delete buffer (force)" })

map("n", "<leader>bo", function()
	local current = vim.api.nvim_get_current_buf()
	local buffers = vim.tbl_filter(function(buffer)
		return buffer ~= current and vim.bo[buffer].buflisted
	end, vim.api.nvim_list_bufs())
	delete_buffers(buffers, false)
end, { desc = "Delete other buffers" })

-- Window management
map("n", "<leader>uw", function()
	vim.wo.wrap = not vim.wo.wrap
	vim.notify("Line wrap " .. (vim.wo.wrap and "enabled" or "disabled"))
end, { desc = "Toggle line wrap" })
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

-- Tabpages are independent window layouts. Use fzf-lua to navigate files/buffers.
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
map("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })

-- Lazygit
map("n", "<leader>gg", function()
	open_lazygit(vim.fs.root(0, ".git") or vim.fn.getcwd())
end, { desc = "Lazygit (Root Dir)" })
map("n", "<leader>gG", function()
	open_lazygit(vim.fn.getcwd())
end, { desc = "Lazygit (cwd)" })
