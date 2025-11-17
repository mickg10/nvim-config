# My Neovim Configuration

Personal Neovim configuration with LSP support, auto-completion, and modern IDE features.

## Features

- **Plugin Management**: lazy.nvim for efficient plugin loading
- **LSP Support**: Full Language Server Protocol integration
  - C++ (clangd)
  - Python (basedpyright)
  - Lua (lua_ls)
  - JSON (jsonls)
- **Auto-completion**: nvim-cmp with LSP and snippet support
- **Fuzzy Finding**: Telescope for file/text searching
- **File Explorer**: Neo-tree with git integration
- **Git Integration**: Gitsigns for inline git status
- **Syntax Highlighting**: Treesitter for accurate highlighting
- **Status Line**: Lualine with custom LSP status
- **Debugging Support**: Trouble.nvim for diagnostics

## Installation

### Prerequisites

- Neovim >= 0.9.0
- Git
- A [Nerd Font](https://www.nerdfonts.com/) (for icons)
- ripgrep (for Telescope live grep)
- fd (optional, for better file finding)
- Node.js (for some LSP servers)

### Quick Start

1. **Backup existing config** (if any):
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   ```

2. **Clone this repository**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/nvim-config.git ~/.config/nvim
   ```

3. **Launch Neovim**:
   ```bash
   nvim
   ```

   On first launch:
   - lazy.nvim will auto-install (bootstrap)
   - All plugins will be automatically downloaded
   - LSP servers will be installed via Mason

4. **Restart Neovim** after initial setup completes

### Machine-Specific Configuration

#### C++ Compiler Path

The configuration supports multiple ways to specify your C++ compiler path for clangd:

**Option 1: Environment Variable** (Recommended for quick setup)
```bash
# Add to your shell profile (~/.bashrc, ~/.zshrc, etc.)
export NVIM_CPP_COMPILER="/path/to/your/compiler/bin/clang++*"

# Examples:
export NVIM_CPP_COMPILER="/usr/bin/g++*"                    # System GCC
export NVIM_CPP_COMPILER="/usr/bin/clang++*"                # System Clang
export NVIM_CPP_COMPILER="/opt/homebrew/bin/clang++*"       # macOS Homebrew
```

**Option 2: Local Configuration File** (Recommended for permanent setup)
```bash
# Copy the example file and edit it
cp ~/.config/nvim/local_config.lua.example ~/.config/nvim/local_config.lua

# Edit local_config.lua to set your compiler path
```

The `local_config.lua` file should contain:
```lua
return {
  cpp_compiler = "/path/to/your/compiler*",
}
```

**Option 3: Default Fallback**
If neither environment variable nor local config is set, the configuration defaults to `/usr/bin/clang++*`

To find your compiler path:
```bash
which clang++  # or g++
```

### Updating

To update plugins:
1. Open Neovim
2. Run `:Lazy update`

To pull latest config changes:
```bash
cd ~/.config/nvim
git pull
```

## Key Bindings

### Leader Key: `Space`

| Key | Description |
|-----|-------------|
| `<leader>e` | Toggle file explorer |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Browse buffers |
| `<leader>fh` | Help tags |
| `<leader>xx` | Trouble diagnostics |
| `<leader>xX` | Trouble diagnostics (buffer) |
| `<leader>cs` | Symbols search |
| `<leader>cl` | LSP log |

### LSP Mappings (in LSP-attached buffers)

| Key | Description |
|-----|-------------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Go to references |
| `K` | Hover documentation |
| `<C-k>` | Signature help |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code actions |
| `<leader>f` | Format document |

### Window Navigation

| Key | Description |
|-----|-------------|
| `<C-h>` | Move to left window |
| `<C-j>` | Move to bottom window |
| `<C-k>` | Move to top window |
| `<C-l>` | Move to right window |

## Plugin List

All plugins are managed by lazy.nvim and defined in `init.lua`:

- **Core**
  - lazy.nvim - Plugin manager
  - nvim-lspconfig - LSP configuration
  - mason.nvim - LSP/DAP/Linter installer

- **Completion**
  - nvim-cmp - Auto-completion
  - LuaSnip - Snippet engine

- **Navigation**
  - telescope.nvim - Fuzzy finder
  - neo-tree.nvim - File explorer

- **Editing**
  - nvim-treesitter - Syntax highlighting
  - gitsigns.nvim - Git integration

- **UI**
  - lualine.nvim - Status line
  - bufferline.nvim - Buffer tabs
  - barbecue.nvim - Breadcrumbs

- **Diagnostics**
  - trouble.nvim - Pretty diagnostics

## Troubleshooting

### Lazy.nvim doesn't auto-install

If lazy.nvim doesn't bootstrap automatically:

```bash
git clone --filter=blob:none https://github.com/folke/lazy.nvim.git \
  --branch=stable ~/.config/nvim/lazy
```

### Icons not displaying

Install a [Nerd Font](https://www.nerdfonts.com/) and configure your terminal to use it.

### LSP servers not working

1. Check Mason installations: `:Mason`
2. Check LSP log: `:LspLog`
3. Ensure language tools are installed (node, python, etc.)

### Python language servers (basedpyright) not installing

If you get "basedpyright-langserver is not executable" errors:

1. **Check pip configuration** - Bad pip config can break installation:
   ```bash
   # Check for problematic pip settings
   pip config list

   # Temporarily bypass pip config for installation
   PIP_CONFIG_FILE=/dev/null nvim -c "MasonInstall basedpyright" -c "q"

   # Or fix pip config permanently
   mv ~/.pip/pip.conf ~/.pip/pip.conf.backup
   ```

2. **Ensure Node.js is installed** (basedpyright needs it):
   ```bash
   sudo apt install nodejs npm
   ```

3. **Force reinstall**:
   ```vim
   :MasonUninstall basedpyright
   :MasonInstall basedpyright
   ```

### C++ LSP not working

Make sure to update the clangd `--query-driver` path in `init.lua` to match your system's compiler location.

## License

This configuration is provided as-is for personal use.

## Contributing

Feel free to fork and customize for your own needs!