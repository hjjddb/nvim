return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      shell = "zsh",
      size = function()
        return math.floor(vim.o.lines * 0.99)  -- ~100% of screen height
      end,
      direction = "horizontal",
      shade_terminals = false,
      persist_size = true,
      persist_mode = true,
    },
  },
}
