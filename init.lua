-- ~/.config/nvim/init.lua

-- Enable true color support
vim.opt.termguicolors = true

-- Machine-specific configuration
-- You can set NVIM_CPP_COMPILER environment variable or create local_config.lua
local cpp_compiler_path = vim.env.NVIM_CPP_COMPILER or "/usr/bin/clang++*"

-- Try to load local configuration if it exists (for machine-specific settings)
-- Create a local_config.lua file with: return { cpp_compiler = "/path/to/your/compiler*" }
local has_local_config, local_config = pcall(require, "local_config")
if has_local_config and local_config.cpp_compiler then
  cpp_compiler_path = local_config.cpp_compiler
end

-- Set up include paths for gf (go to file)
vim.opt.path:append('**')  -- Search recursively in subdirectories
vim.opt.path:append('runtime/cpp/include')
vim.opt.path:append('include')
vim.opt.suffixesadd:append('.hpp')
vim.opt.suffixesadd:append('.cpp')
vim.opt.suffixesadd:append('.h')

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
vim.fn.system({"git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", lazypath})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
{ 'junegunn/fzf.vim', dependencies = { 'junegunn/fzf' } },
{ 'nvim-telescope/telescope.nvim', tag = '0.1.8', dependencies = { 'nvim-lua/plenary.nvim' } },
{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
{ 'neovim/nvim-lspconfig' ,     dependencies = {        { "mason-org/mason.nvim", opts = {} },        "neovim/nvim-lspconfig",    },},
{ 'mason-org/mason.nvim' },
{ 'mason-org/mason-lspconfig.nvim' ,     dependencies = {        { "mason-org/mason.nvim", opts = {} },        "neovim/nvim-lspconfig",    },},
{ 'WhoIsSethDaniel/mason-tool-installer.nvim' },
{ 'lewis6991/gitsigns.nvim' },
{
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' }
},
{
  "folke/trouble.nvim",
  opts = {}, -- for default options, refer to the configuration section for custom setup.
  cmd = "Trouble",
  keys = {
    {
      "<leader>xx",
      "<cmd>Trouble diagnostics toggle<cr>",
      desc = "Diagnostics (Trouble)",
    },
    {
      "<leader>xX",
      "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
      desc = "Buffer Diagnostics (Trouble)",
    },
    {
      "<leader>cs",
      "<cmd>Trouble symbols toggle focus=false<cr>",
      desc = "Symbols (Trouble)",
    },
    {
      "<leader>cl",
      "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
      desc = "LSP Definitions / references / ... (Trouble)",
    },
    {
      "<leader>xL",
      "<cmd>Trouble loclist toggle<cr>",
      desc = "Location List (Trouble)",
    },
    {
      "<leader>xQ",
      "<cmd>Trouble qflist toggle<cr>",
      desc = "Quickfix List (Trouble)",
    },
  },
},
{ "nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate"},
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("neo-tree").setup({
        close_if_last_window = false,
        popup_border_style = "rounded",
        enable_git_status = true,
        enable_diagnostics = true,
        default_component_configs = {
          container = {
            enable_character_fade = true
          },
          indent = {
            indent_size = 2,
            padding = 1,
            with_markers = true,
            indent_marker = "│",
            last_indent_marker = "└",
            highlight = "NeoTreeIndentMarker",
          },
          icon = {
            folder_closed = "",
            folder_open = "",
            folder_empty = "󰜌",
            default = "*",
            highlight = "NeoTreeFileIcon"
          },
          modified = {
            symbol = "[+]",
            highlight = "NeoTreeModified",
          },
          name = {
            trailing_slash = false,
            use_git_status_colors = true,
            highlight = "NeoTreeFileName",
          },
          git_status = {
            symbols = {
              added     = "✚",
              modified  = "",
              deleted   = "✖",
              renamed   = "󰁕",
              untracked = "",
              ignored   = "",
              unstaged  = "󰄱",
              staged    = "",
              conflict  = "",
            }
          },
        },
        window = {
          position = "left",
          width = 30,
          mapping_options = {
            noremap = true,
            nowait = true,
          },
          mappings = {
            ["<space>"] = {
              "toggle_node",
              nowait = false,
            },
            ["<2-LeftMouse>"] = "open",
            ["<cr>"] = "open",
            ["<esc>"] = "cancel",
            ["P"] = { "toggle_preview", config = { use_float = true } },
            ["l"] = "focus_preview",
            ["S"] = "open_split",
            ["s"] = "open_vsplit",
            ["t"] = "open_tabnew",
            ["w"] = "open_with_window_picker",
            ["C"] = "close_node",
            ["z"] = "close_all_nodes",
            ["a"] = {
              "add",
              config = {
                show_path = "relative"
              }
            },
            ["A"] = "add_directory",
            ["d"] = "delete",
            ["r"] = "rename",
            ["y"] = "copy_to_clipboard",
            ["x"] = "cut_to_clipboard",
            ["p"] = "paste_from_clipboard",
            ["c"] = "copy",
            ["m"] = "move",
            ["q"] = "close_window",
            ["R"] = "refresh",
            ["?"] = "show_help",
            ["<"] = "prev_source",
            [">"] = "next_source",
          }
        },
        filesystem = {
          filtered_items = {
            visible = false,
            hide_dotfiles = false,
            hide_gitignored = false,
            hide_hidden = false,
            hide_by_name = {
              ".DS_Store",
              "thumbs.db",
              "__pycache__",
            },
          },
          follow_current_file = {
            enabled = true,
            leave_dirs_open = false,
          },
          group_empty_dirs = false,
          hijack_netrw_behavior = "open_current",
          use_libuv_file_watcher = true,
        },
        git_status = {
          window = {
            position = "float",
            mappings = {
              ["A"]  = "git_add_all",
              ["gu"] = "git_unstage_file",
              ["ga"] = "git_add_file",
              ["gr"] = "git_revert_file",
              ["gc"] = "git_commit",
              ["gp"] = "git_push",
              ["gg"] = "git_commit_and_push",
            }
          }
        }
      })
    end,
  },
  {
    "antosha417/nvim-lsp-file-operations",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-neo-tree/neo-tree.nvim", -- makes sure that this loads after Neo-tree.
    },
    config = function()
      require("lsp-file-operations").setup()
    end,
  },
  {
    "s1n7ax/nvim-window-picker",
    version = "2.*",
    config = function()
      require("window-picker").setup({
        filter_rules = {
          include_current_win = false,
          autoselect_one = true,
          -- filter using buffer options
          bo = {
            -- if the file type is one of following, the window will be ignored
            filetype = { "neo-tree", "neo-tree-popup", "notify" },
            -- if the buffer type is one of following, the window will be ignored
            buftype = { "terminal", "quickfix" },
          },
        },
      })
    end,
  },
  {
  "folke/edgy.nvim",
  event = "VeryLazy",
  init = function()
    vim.opt.laststatus = 3
    vim.opt.splitkeep = "screen"
  end,
  opts = {
    bottom = {
      -- toggleterm / lazyterm at the bottom with a height of 40% of the screen
      {
        ft = "toggleterm",
        size = { height = 0.4 },
        -- exclude floating windows
        filter = function(buf, win)
          return vim.api.nvim_win_get_config(win).relative == ""
        end,
      },
      {
        ft = "lazyterm",
        title = "LazyTerm",
        size = { height = 0.4 },
        filter = function(buf)
          return not vim.b[buf].lazyterm_cmd
        end,
      },
      "Trouble",
      { ft = "qf", title = "QuickFix" },
      {
        ft = "help",
        size = { height = 20 },
        -- only show help buffers
        filter = function(buf)
          return vim.bo[buf].buftype == "help"
        end,
      },
      { ft = "spectre_panel", size = { height = 0.4 } },
    },
    left = {
      -- Neo-tree filesystem always takes half the screen height
      {
        title = "Neo-Tree",
        ft = "neo-tree",
        filter = function(buf)
          return vim.b[buf].neo_tree_source == "filesystem"
        end,
        size = { height = 0.5 },
      },
      {
        title = "Neo-Tree Git",
        ft = "neo-tree",
        filter = function(buf)
          return vim.b[buf].neo_tree_source == "git_status"
        end,
        pinned = true,
        collapsed = true, -- show window as closed/collapsed on start
        open = "Neotree position=right git_status",
      },
      {
        title = "Neo-Tree Buffers",
        ft = "neo-tree",
        filter = function(buf)
          return vim.b[buf].neo_tree_source == "buffers"
        end,
        pinned = true,
        collapsed = true, -- show window as closed/collapsed on start
        open = "Neotree position=top buffers",
      },
      {
        title = function()
          local buf_name = vim.api.nvim_buf_get_name(0) or "[No Name]"
          return vim.fn.fnamemodify(buf_name, ":t")
        end,
        ft = "Outline",
        pinned = true,
        open = "SymbolsOutlineOpen",
        
      },
      -- any other neo-tree windows
      "neo-tree",
    },
  },
},
{'akinsho/bufferline.nvim', version = "*", dependencies = 'nvim-tree/nvim-web-devicons'},

-- Breadcrumbs/Context display plugins
{
  "SmiteshP/nvim-navic",
  lazy = true,
  config = function()
    require("nvim-navic").setup({
      icons = {
        File          = "󰈙 ",
        Module        = " ",
        Namespace     = "󰌗 ",
        Package       = " ",
        Class         = "󰌗 ",
        Method        = "󰆧 ",
        Property      = " ",
        Field         = " ",
        Constructor   = " ",
        Enum          = "󰕘",
        Interface     = "󰕘",
        Function      = "󰊕 ",
        Variable      = "󰆧 ",
        Constant      = "󰏿 ",
        String        = " ",
        Number        = "󰎠 ",
        Boolean       = "◩ ",
        Array         = "󰅪 ",
        Object        = "󰅩 ",
        Key           = "󰌋 ",
        Null          = "󰟢 ",
        EnumMember    = " ",
        Struct        = "󰌗 ",
        Event         = " ",
        Operator      = "󰆕 ",
        TypeParameter = "󰊄 ",
      },
      lsp = {
        auto_attach = true,
        preference = nil,
      },
      highlight = true,
      separator = " > ",
      depth_limit = 0,
      depth_limit_indicator = "..",
      safe_output = true,
      lazy_update_context = false,
      click = false,
    })
  end,
},
{
  "utilyre/barbecue.nvim",
  name = "barbecue",
  version = "*",
  dependencies = {
    "SmiteshP/nvim-navic",
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    -- Show the breadcrumb at the top of the window
    attach_navic = true,
    create_autocmd = true,
    show_dirname = true,
    show_basename = true,
    show_modified = true,
    modified = function(bufnr)
      return vim.bo[bufnr].modified
    end,
    theme = "auto",
    lead_custom_section = function()
      return " " .. os.date("%R")
    end,
  },
},

-- Autocomplete plugins
{ 'hrsh7th/nvim-cmp' },
{ 'hrsh7th/cmp-nvim-lsp' },
{ 'hrsh7th/cmp-buffer' },
{ 'hrsh7th/cmp-path' },
{ 'hrsh7th/cmp-cmdline' },
{ 'L3MON4D3/LuaSnip' },
{ 'saadparwaiz1/cmp_luasnip' },
})

-- Custom component to show LSP status with progress
local function lsp_status()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then
    return '󰒲 No LSP'  -- Icon indicating no LSP
  end

  local client_names = {}
  local any_loading = false

  for _, client in ipairs(clients) do
    -- Check if client is still initializing
    if client.initialized and not client.is_stopped() then
      table.insert(client_names, client.name)
    else
      any_loading = true
    end
  end

  if #client_names == 0 and any_loading then
    return '󰒲 Loading...'  -- LSP is starting up
  end

  -- Show active LSP clients with an icon
  return '󰒋 ' .. table.concat(client_names, ', ')  -- Icon with LSP names
end

-- Track LSP loading progress
local lsp_progress = {}
vim.api.nvim_create_autocmd("LspProgress", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client then
      lsp_progress[client.name] = args.data.params.value
      vim.cmd("redrawstatus")
    end
  end,
})

-- Enhanced LSP status with progress indicator and colors
local function lsp_status_with_progress()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then
    return '󰒲 No LSP'
  end

  local client_names = {}
  local any_loading = false

  for _, client in ipairs(clients) do
    if client.initialized and not client.is_stopped() then
      table.insert(client_names, client.name)
    else
      any_loading = true
    end
  end

  if #client_names == 0 and any_loading then
    return '󰒲 Loading...'
  end

  local status_text = '󰒋 ' .. table.concat(client_names, ', ')

  -- Check if any client is doing work
  for client_name, progress in pairs(lsp_progress) do
    if progress and progress.kind == "begin" then
      status_text = status_text .. " 󰔟"  -- Add spinner icon when working
    end
  end

  return status_text
end

-- Separate function for LSP status color based on diagnostics
local function lsp_status_color()
  local has_errors = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR }) > 0
  local has_warnings = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN }) > 0

  if has_errors then
    return { fg = '#ff6c6b' }  -- Red for errors
  elseif has_warnings then
    return { fg = '#ECBE7B' }  -- Orange for warnings
  else
    return { fg = '#98be65' }  -- Green for all good
  end
end

require('lualine').setup({
  options = {
    icons_enabled = true,
    theme = 'auto'
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics'}, -- Add 'diagnostics' here
    lualine_c = {
      'filename',
      {
        lsp_status_with_progress,
        color = lsp_status_color,
      }
    },
    lualine_x = {'encoding', 'fileformat', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {'location'}
  }
})

require('mason').setup()
require('mason-lspconfig').setup()
require('mason-tool-installer').setup({
	ensure_installed = {
		"basedpyright",
		"lua_ls",
		"stylua",
		"rust_analyzer",
		"bzl",
		"clangd",
		"cmakelang",
		"cmakelint",
		"clang-format",
		"cpplint",
		"pyflakes",
		"golangci-lint",
		"yamllint",
		"json-lsp"
	}
})
require'nvim-treesitter.configs'.setup {
  -- A list of parser names, or "all" (the listed parsers MUST always be installed)
  ensure_installed = { "c", "cpp", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "bash", "cmake",  },

  -- Install parsers synchronously (only applied to `ensure_installed`)
  sync_install = true,

  -- Automatically install missing parsers when entering buffer
  -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
  auto_install = true,

  -- List of parsers to ignore installing (or "all")
  ignore_install = { "python" },

  ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
  -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

  highlight = {
    enable = true,

    -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
    -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
    -- the name of the parser)
    -- list of language that will be disabled
    disable = { "python" },

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
    -- Using this option may slow down your editor, and you may see some duplicate highlights.
    -- Instead of true it can also be a list of languages
    additional_vim_regex_highlighting = false,
  },
}

-- Configure nvim-cmp for autocomplete
local cmp = require('cmp')
local luasnip = require('luasnip')

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),  -- Manually trigger completion
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { 'i', 's' }),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { 'i', 's' }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  }),
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
})

-- Setup for command line
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' }
  }, {
    { name = 'cmdline' }
  })
})

-- Setup for search
cmp.setup.cmdline('/', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = 'buffer' }
  }
})

-- Configure diagnostic display settings
vim.diagnostic.config({
  virtual_text = true,  -- Show inline error text
  signs = true,         -- Show signs in the gutter
  underline = true,     -- Underline errors
  update_in_insert = false,  -- Don't update diagnostics while typing
  severity_sort = true,      -- Sort by severity
  float = {
    border = 'rounded',
    source = 'always',  -- Show source of diagnostic
    header = '',
    prefix = '',
  },
})

-- Auto-show diagnostic popup after 2 seconds of cursor idle
vim.o.updatetime = 2000  -- 2 seconds in milliseconds
vim.api.nvim_create_autocmd({ "CursorHold" }, {
  pattern = "*",
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      border = 'rounded',
      source = 'always',
      prefix = ' ',
      scope = 'cursor',
    })
  end
})

-- Set up LSP capabilities for nvim-cmp
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- ============================================================================
-- KEYBINDINGS - All keyboard shortcuts defined here
-- ============================================================================
-- Note: LSP-specific bindings (gd, K, gr, etc.) are in on_attach function below
-- ============================================================================

-- Telescope (Fuzzy Finder)
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { desc = 'Telescope document symbols' })
vim.keymap.set('n', '<leader>fw', builtin.lsp_workspace_symbols, { desc = 'Telescope workspace symbols' })
vim.keymap.set('n', '<leader>fd', builtin.lsp_definitions, { desc = 'Telescope definitions' })
vim.keymap.set('n', '<leader>fr', builtin.lsp_references, { desc = 'Telescope references' })

-- LSP (additional to on_attach bindings)
vim.keymap.set('n', '<leader>h', vim.lsp.buf.hover, { noremap = true, silent = true, desc = 'LSP Hover' })

-- Neo-tree (File Explorer)
vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { noremap = true, silent = true, desc = 'Toggle file explorer' })
vim.keymap.set('n', '<leader>E', ':Neotree reveal<CR>', { noremap = true, silent = true, desc = 'Reveal current file in explorer' })
vim.keymap.set('n', '<C-n>', ':Neotree toggle<CR>', { noremap = true, silent = true, desc = 'Toggle file explorer' })

-- Inlay Hints (Type annotations)
vim.keymap.set('n', '<leader>th', function()
  local current_buf = vim.api.nvim_get_current_buf()
  local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = current_buf })
  vim.lsp.inlay_hint.enable(not enabled, { bufnr = current_buf })
  print("Inlay hints: " .. (enabled and "OFF" or "ON"))
end, { noremap = true, silent = false, desc = 'Toggle inlay hints (auto types)' })

-- Tab Navigation
vim.keymap.set('n', '<leader>-', ':tabprevious<CR>', { noremap = true, silent = true, desc = 'Previous tab' })
vim.keymap.set('n', '<leader>=', ':tabnext<CR>', { noremap = true, silent = true, desc = 'Next tab' })

-- ============================================================================
-- LSP on_attach function for keybindings
local on_attach = function(client, bufnr)
  local opts = { noremap=true, silent=true, buffer=bufnr }

  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)  -- Back to standard definition
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
  vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
  vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format { async = true } end, opts)

  -- Enable semantic token highlighting if supported
  if client.server_capabilities.semanticTokensProvider then
    vim.lsp.semantic_tokens.start(bufnr, client.id)
  end

  -- Enable inlay hints if supported (shows auto types, parameter names, etc.)
  if client.server_capabilities.inlayHintProvider then
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
  end
end

-- Configure clangd for C++
vim.lsp.config('clangd', {
  on_attach = on_attach,
  capabilities = capabilities,
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders",
    "--fallback-style=llvm",
    "--header-insertion-decorators",
    "--all-scopes-completion",
    "--pch-storage=memory",
    "--query-driver=" .. cpp_compiler_path,
  },
  init_options = {
    usePlaceholders = true,
    completeUnimported = true,
    clangdFileStatus = true,
  },
  root_dir = vim.fs.root(0, {".git", "compile_commands.json"})
})

-- Configure lua_ls
vim.lsp.config('lua_ls', {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
      },
      diagnostics = {
        globals = {
          'vim',
          'require'
        },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

-- Configure basedpyright for Python
vim.lsp.config('basedpyright', {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    basedpyright = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
        typeCheckingMode = "basic",  -- or "strict" for more checking
      },
    },
  },
  root_dir = vim.fs.root(0, {"pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git"}),
})

-- Configure jsonls for JSON files
vim.lsp.config('jsonls', {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    json = {
      schemas = {
        -- Add common schema mappings
        {
          fileMatch = {"package.json"},
          url = "https://json.schemastore.org/package.json"
        },
        {
          fileMatch = {"tsconfig.json", "tsconfig.*.json"},
          url = "https://json.schemastore.org/tsconfig.json"
        },
        {
          fileMatch = {".eslintrc.json", ".eslintrc"},
          url = "https://json.schemastore.org/eslintrc.json"
        },
        {
          fileMatch = {"composer.json"},
          url = "https://getcomposer.org/schema.json"
        },
      },
      validate = { enable = true },
      format = { enable = true },
    },
  },
  root_dir = vim.fs.root(0, {".git", "package.json"}),
})

-- Enable the LSP servers
vim.lsp.enable('clangd')
vim.lsp.enable('lua_ls')
vim.lsp.enable('basedpyright')
vim.lsp.enable('jsonls')

-- Configure Telescope
require('telescope').setup({
  defaults = {
    mappings = {
      i = {
        ["<C-j>"] = "move_selection_next",
        ["<C-k>"] = "move_selection_previous",
      },
    },
    file_ignore_patterns = { "%.git/", "node_modules", "build/" },
  },
  pickers = {
    lsp_definitions = {
      show_line = false,
      trim_text = true,
    },
    lsp_references = {
      show_line = false,
      trim_text = true,
    },
  },
})

-- Load fzf extension for better sorting
pcall(require('telescope').load_extension, 'fzf')

-- Configure gitsigns for git status in gutter
require('gitsigns').setup({
  signs = {
    add          = { text = '│' },
    change       = { text = '│' },
    delete       = { text = '_' },
    topdelete    = { text = '‾' },
    changedelete = { text = '~' },
    untracked    = { text = '┆' },
  },
  signcolumn = true,  -- Toggle with `:Gitsigns toggle_signs`
  numhl      = false, -- Toggle with `:Gitsigns toggle_numhl`
  linehl     = false, -- Toggle with `:Gitsigns toggle_linehl`
  word_diff  = false, -- Toggle with `:Gitsigns toggle_word_diff`
  watch_gitdir = {
    follow_files = true
  },
  attach_to_untracked = true,
  current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
    delay = 1000,
    ignore_whitespace = false,
    virt_text_priority = 100,
  },
  current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
  sign_priority = 6,
  update_debounce = 100,
  status_formatter = nil, -- Use default
  max_file_length = 40000, -- Disable if file is longer than this (in lines)
  preview_config = {
    -- Options passed to nvim_open_win
    border = 'single',
    style = 'minimal',
    relative = 'cursor',
    row = 0,
    col = 1
  },
  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navigation
    map('n', ']c', function()
      if vim.wo.diff then return ']c' end
      vim.schedule(function() gs.next_hunk() end)
      return '<Ignore>'
    end, {expr=true, desc='Next git hunk'})

    map('n', '[c', function()
      if vim.wo.diff then return '[c' end
      vim.schedule(function() gs.prev_hunk() end)
      return '<Ignore>'
    end, {expr=true, desc='Previous git hunk'})

    -- Actions
    map('n', '<leader>hs', gs.stage_hunk, {desc='Stage hunk'})
    map('n', '<leader>hr', gs.reset_hunk, {desc='Reset hunk'})
    map('v', '<leader>hs', function() gs.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end, {desc='Stage hunk'})
    map('v', '<leader>hr', function() gs.reset_hunk {vim.fn.line('.'), vim.fn.line('v')} end, {desc='Reset hunk'})
    map('n', '<leader>hS', gs.stage_buffer, {desc='Stage buffer'})
    map('n', '<leader>hu', gs.undo_stage_hunk, {desc='Undo stage hunk'})
    map('n', '<leader>hR', gs.reset_buffer, {desc='Reset buffer'})
    map('n', '<leader>hp', gs.preview_hunk, {desc='Preview hunk'})
    map('n', '<leader>hb', function() gs.blame_line{full=true} end, {desc='Blame line'})
    map('n', '<leader>tb', gs.toggle_current_line_blame, {desc='Toggle blame line'})
    map('n', '<leader>hd', gs.diffthis, {desc='Diff this'})
    map('n', '<leader>hD', function() gs.diffthis('~') end, {desc='Diff this ~'})
    map('n', '<leader>td', gs.toggle_deleted, {desc='Toggle deleted'})

    -- Text object
    map({'o', 'x'}, 'ih', ':<C-U>Gitsigns select_hunk<CR>', {desc='Select hunk'})
  end
})

-- Create custom LspHover command
vim.api.nvim_create_user_command('LspHover', function()
  vim.lsp.buf.hover()
end, {
  desc = 'Show LSP hover information for symbol under cursor'
})

-- Configure inlay hints styling (subtle, non-intrusive)
vim.api.nvim_set_hl(0, 'LspInlayHint', {
  fg = '#6c7d9c',  -- Subtle gray-blue color
  italic = true,
  bg = 'NONE'
})

-- Configure semantic token highlighting with distinct colors
-- Use custom colors for better differentiation
vim.api.nvim_set_hl(0, '@lsp.type.enum', { fg = '#FF8800', bold = true })  -- Orange, bold
vim.api.nvim_set_hl(0, '@lsp.type.enumMember', { fg = '#D7BA7D' })  -- Gold/tan for enum values
vim.api.nvim_set_hl(0, '@lsp.type.class', { fg = '#4EC9B0' })  -- Teal for classes
vim.api.nvim_set_hl(0, '@lsp.type.namespace', { fg = '#4EC9B0', italic = true })  -- Teal italic
vim.api.nvim_set_hl(0, '@lsp.type.typeParameter', { fg = '#B5CEA8' })  -- Light green for template params
vim.api.nvim_set_hl(0, '@lsp.type.macro', { fg = '#C586C0' })  -- Purple for macros
vim.api.nvim_set_hl(0, '@lsp.type.parameter', { fg = '#9CDCFE' })  -- Light blue
vim.api.nvim_set_hl(0, '@lsp.type.property', { fg = '#9CDCFE' })  -- Light blue
vim.api.nvim_set_hl(0, '@lsp.type.variable', { fg = '#9CDCFE' })  -- Light blue
vim.api.nvim_set_hl(0, '@lsp.type.function', { fg = '#DCDCAA' })  -- Yellow
vim.api.nvim_set_hl(0, '@lsp.type.method', { fg = '#DCDCAA' })  -- Yellow

-- Set LSP semantic tokens to have higher priority than treesitter
vim.highlight.priorities.semantic_tokens = 125
