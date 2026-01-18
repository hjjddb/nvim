# Neovim Config

LazyVim-based config with VS Code-like panels.

## Structure

```
~/.config/nvim/
├── init.lua                    # Entry point
└── lua/
    ├── config/
    │   ├── lazy.lua            # LazyVim bootstrap + extras
    │   ├── options.lua         # Vim options
    │   ├── keymaps.lua         # Custom keybindings
    │   └── autocmds.lua        # Auto-commands
    └── plugins/
        ├── panel.lua           # Edgy layout + PanelState module
        └── terminal.lua        # Toggleterm config
```

## Key Plugins

| Plugin | Purpose |
|--------|---------|
| **LazyVim** | Base distribution |
| **edgy.nvim** | VS Code-like panel layout |
| **neo-tree.nvim** | File explorer (sidebar) |
| **toggleterm.nvim** | Terminal |
| **trouble.nvim** | Diagnostics/output panel |

## Keybindings

| Key | Action |
|-----|--------|
| `<leader>fc` | Focus editor (code) |
| `<leader>fe` | Focus explorer |
| `<leader>fs` | Focus shell/terminal |
| `<leader>e` | Toggle sidebar (explorer) |
| `<leader>j` | Toggle panel (remembers last component) |
| `<leader>ph` | Panel: Terminal |
| `<leader>pj` | Panel: Output/Diagnostics |
| `<leader>pk` | Panel: Debug |
| `<Esc>` (in terminal) | Exit terminal mode |

## Panel System

### Architecture

- **PanelState** module in `lua/plugins/panel.lua` manages panel state
- Only ONE panel component visible at a time (terminal/output/debug)
- `<leader>j` remembers last used component
- Panel height: 99% of screen (full height)

### PanelState API

```lua
_G.PanelState.toggle_panel()      -- Toggle last used panel
_G.PanelState.show_panel("terminal")  -- Show specific panel
_G.PanelState.close_all_panels()  -- Close all panels
_G.PanelState.is_any_panel_open() -- Check if panel is open
```

## Layout

```
+------------------+------------------+
|                  |                  |
|    Sidebar       |     Editor       |
|   (neo-tree)     |                  |
|                  |                  |
+------------------+------------------+
|        Bottom Panel (99% height)    |
|   terminal | output | debug         |
+-----------------+-------------------+
```

- Sidebar and panel don't overlap
- Panel respects sidebar width
- Only one panel component at a time

## LazyVim Extras Enabled

- `lazyvim.plugins.extras.ui.edgy` - Panel management
- `lazyvim.plugins.extras.editor.neo-tree` - File explorer
