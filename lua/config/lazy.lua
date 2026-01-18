-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim with LazyVim
require("lazy").setup({
  spec = {
    -- LazyVim base
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- LazyVim extras: UI
    { import = "lazyvim.plugins.extras.ui.edgy" },              -- Panel layout

    -- LazyVim extras: AI
    { import = "lazyvim.plugins.extras.ai.claudecode" },        -- Claude Code integration

    -- LazyVim extras: Languages
    { import = "lazyvim.plugins.extras.lang.python" },          -- pyright, ruff, debugpy
    { import = "lazyvim.plugins.extras.lang.typescript" },      -- typescript LSP
    { import = "lazyvim.plugins.extras.lang.json" },            -- JSON schemas
    { import = "lazyvim.plugins.extras.lang.yaml" },            -- YAML schemas
    { import = "lazyvim.plugins.extras.formatting.prettier" },  -- Prettier formatter
    { import = "lazyvim.plugins.extras.linting.eslint" },       -- ESLint

    -- LazyVim extras: Editor
    { import = "lazyvim.plugins.extras.editor.neo-tree" },      -- File explorer
    { import = "lazyvim.plugins.extras.editor.telescope" },     -- Fuzzy finder
    { import = "lazyvim.plugins.extras.editor.harpoon2" },      -- Quick file marks
    { import = "lazyvim.plugins.extras.editor.aerial" },        -- Code structure
    { import = "lazyvim.plugins.extras.editor.illuminate" },    -- Highlight occurrences

    -- LazyVim extras: Debug & Test
    { import = "lazyvim.plugins.extras.dap.core" },             -- DAP debugger
    { import = "lazyvim.plugins.extras.test.core" },            -- Neotest

    -- Custom plugins
    { import = "plugins" },
  },
  defaults = {
    lazy = false,
    version = false,
  },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = { enabled = true },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
