-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Toggle sidebar (works from any window including terminal)
map({ "n", "t" }, "<leader>b", function()
  require("neo-tree.command").execute({ toggle = true, dir = vim.loop.cwd() })
end, { desc = "Toggle Sidebar" })

-- Toggle bottom panel (shows last used component)
map({ "n", "t" }, "<leader>j", function()
  _G.PanelState.toggle_panel()
end, { desc = "Toggle Panel" })

-- Panel component shortcuts
map({ "n", "t" }, "<leader>ph", function()
  _G.PanelState.show_panel("terminal")
end, { desc = "Panel: Terminal" })

map({ "n", "t" }, "<leader>pj", function()
  _G.PanelState.show_panel("output")
end, { desc = "Panel: Output/Diagnostics" })

map({ "n", "t" }, "<leader>pk", function()
  _G.PanelState.show_panel("debug")
end, { desc = "Panel: Debug" })

-- Make Esc exit terminal mode (so keymaps work from terminal)
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Also allow Ctrl+[ as alternative (same as Esc)
map("t", "<C-[>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Focus switching: <leader>f[c/e/s]
map({ "n", "t" }, "<leader>fc", function()
  -- Focus editor (find first non-special window)
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    local ft = vim.bo[buf].filetype
    local bt = vim.bo[buf].buftype
    -- Skip neo-tree, terminal, edgy panels, etc.
    if ft ~= "neo-tree" and ft ~= "toggleterm" and ft ~= "Trouble" and ft ~= "edgy" and bt ~= "terminal" and bt ~= "nofile" then
      vim.api.nvim_set_current_win(win)
      return
    end
  end
end, { desc = "Focus Editor" })

map({ "n", "t" }, "<leader>fe", function()
  -- Focus explorer (neo-tree)
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == "neo-tree" then
      vim.api.nvim_set_current_win(win)
      return
    end
  end
  -- If not open, open it
  require("neo-tree.command").execute({ focus = true, dir = vim.loop.cwd() })
end, { desc = "Focus Explorer" })

map({ "n", "t" }, "<leader>fs", function()
  -- Focus terminal (toggleterm)
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == "toggleterm" then
      vim.api.nvim_set_current_win(win)
      vim.cmd("startinsert")
      return
    end
  end
  -- If not open, show terminal panel
  _G.PanelState.show_panel("terminal")
end, { desc = "Focus Shell/Terminal" })

-- Navigate between window groups
map("n", "<leader>th", "<C-w>h", { desc = "Go to left group" })
map("n", "<leader>tj", "<C-w>j", { desc = "Go to down group" })
map("n", "<leader>tk", "<C-w>k", { desc = "Go to up group" })
map("n", "<leader>tl", "<C-w>l", { desc = "Go to right group" })

-- Move editor to another group
local function move_editor_to(direction)
  local buf = vim.api.nvim_get_current_buf()
  local cur_win = vim.api.nvim_get_current_win()

  -- Try to move to target window
  vim.cmd("wincmd " .. direction)
  local target_win = vim.api.nvim_get_current_win()

  if target_win == cur_win then
    -- No window in that direction, create a split
    local split_cmd = ({ h = "leftabove vsplit", l = "rightbelow vsplit", j = "rightbelow split", k = "leftabove split" })[direction]
    vim.cmd(split_cmd)
    vim.api.nvim_set_current_buf(buf)
    -- Close original window
    vim.api.nvim_win_close(cur_win, false)
  else
    -- Window exists, open buffer there
    vim.api.nvim_set_current_buf(buf)
    -- Close original window
    vim.api.nvim_win_close(cur_win, false)
  end
end

map("n", "<leader>sh", function() move_editor_to("h") end, { desc = "Move editor to left group" })
map("n", "<leader>sj", function() move_editor_to("j") end, { desc = "Move editor to down group" })
map("n", "<leader>sk", function() move_editor_to("k") end, { desc = "Move editor to up group" })
map("n", "<leader>sl", function() move_editor_to("l") end, { desc = "Move editor to right group" })
