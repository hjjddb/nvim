-- Panel state management module
local PanelState = {}
PanelState.last_panel = "terminal" -- default

function PanelState.is_terminal_open()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    local ft = vim.bo[buf].filetype
    if ft == "toggleterm" then
      return true
    end
  end
  return false
end

function PanelState.is_trouble_open()
  local ok, trouble = pcall(require, "trouble")
  if ok and trouble.is_open then
    return trouble.is_open()
  end
  return false
end

function PanelState.is_dap_open()
  local ok, dapui = pcall(require, "dapui")
  if ok then
    -- Check if any dap window is open
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      local buf = vim.api.nvim_win_get_buf(win)
      local ft = vim.bo[buf].filetype
      if ft:match("^dap") then
        return true
      end
    end
  end
  return false
end

function PanelState.is_any_panel_open()
  return PanelState.is_terminal_open() or PanelState.is_trouble_open() or PanelState.is_dap_open()
end

function PanelState.close_all_panels()
  -- Close terminal
  pcall(function()
    local terms = require("toggleterm.terminal").get_all()
    for _, term in ipairs(terms) do
      term:close()
    end
  end)
  -- Close trouble
  pcall(function()
    vim.cmd("Trouble close")
  end)
  -- Close DAP UI
  pcall(function()
    require("dapui").close()
  end)
end

function PanelState.show_panel(panel_type)
  PanelState.close_all_panels()
  PanelState.last_panel = panel_type

  vim.defer_fn(function()
    if panel_type == "terminal" then
      local height = math.floor(vim.o.lines * 0.99)
      vim.cmd("ToggleTerm size=" .. height .. " direction=horizontal")
    elseif panel_type == "output" then
      vim.cmd("Trouble diagnostics toggle")
    elseif panel_type == "debug" then
      pcall(function()
        require("dapui").open()
      end)
    end
  end, 50)
end

function PanelState.toggle_panel()
  if PanelState.is_any_panel_open() then
    PanelState.close_all_panels()
  else
    PanelState.show_panel(PanelState.last_panel)
  end
end

-- Make globally accessible
_G.PanelState = PanelState

-- Plugin specs
return {
  -- Edgy for VS Code-like panel layout
  {
    "folke/edgy.nvim",
    event = "VeryLazy",
    opts = {
      -- Bottom panel (respects left sidebar)
      bottom = {
        { title = "Terminal", ft = "toggleterm", size = { height = 0.99 } },
        { title = "Trouble", ft = "trouble", size = { height = 0.99 } },
        { title = "Quickfix", ft = "qf" },
        { title = "Help", ft = "help" },
        { title = "DAP Console", ft = "dap-repl" },
        { title = "DAP Scopes", ft = "dapui_scopes" },
      },
      -- Left sidebar (prioritized)
      left = {
        {
          title = "Explorer",
          ft = "neo-tree",
          filter = function(buf)
            return vim.b[buf].neo_tree_source == "filesystem"
          end,
          size = { width = 0.2 },
          pinned = true,
        },
      },
      animate = { enabled = false },
    },
  },

  -- Neo-tree file explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
    },
  },

  -- Trouble for diagnostics/output
  {
    "folke/trouble.nvim",
    opts = {},
  },
}
