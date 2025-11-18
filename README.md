# Neovim Configuration

A modern, feature-rich Neovim configuration built with Lua, optimized for development in Lua, JavaScript/TypeScript, Svelte, HTML, CSS, and C.

## 🚀 Features

- **Plugin Manager**: [lazy.nvim](https://github.com/folke/lazy.nvim) for fast plugin management
- **LSP Support**: Native LSP with auto-completion and diagnostics
- **Emmet Support**: HTML/CSS abbreviation expansion in multiple file types
- **Debugging**: Full DAP support for JavaScript/TypeScript
- **Git Integration**: Inline git signs and operations
- **Fuzzy Finding**: Telescope for files, text, and more
- **Auto-formatting**: Format on save with language-specific formatters
- **Syntax Highlighting**: Treesitter for advanced syntax highlighting
- **Multiple Themes**: 10+ colorschemes included
- **Beautiful UI**: Custom dashboard, statusline, and file explorer

---

## 📦 Installed Plugins

### Core Functionality

#### 🔍 **Telescope** - Fuzzy Finder
- **Plugin**: [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- **Description**: Highly extendable fuzzy finder over lists
- **Keybindings**:
  - `<leader>ff` - Find files
  - `<leader>fg` - Live grep (search in files)
  - `<leader>fb` - Browse open buffers
  - `<leader>fh` - Search help tags
- **Commands**: `:Telescope find_files`, `:Telescope live_grep`, `:Telescope colorscheme`, `:Telescope oldfiles`

#### 📁 **Neo-tree** - File Explorer
- **Plugin**: [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
- **Description**: File browser with tree structure
- **Keybindings**:
  - `<leader>e` - Toggle file tree
- **Within Neo-tree**: `a` (add), `d` (delete), `r` (rename), `c` (copy), `m` (move), `?` (help)
- **Commands**: `:Neotree toggle`, `:Neotree reveal`, `:Neotree focus`

#### 💻 **FloaTerm** - Terminal Integration
- **Plugin**: [vim-floaterm](https://github.com/voldikss/vim-floaterm)
- **Description**: Floating terminal window
- **Keybindings**:
  - `<C-;>` (Ctrl + Semicolon) - Toggle terminal
  - `<Esc>` - Exit terminal insert mode
- **Commands**: `:FloatermToggle`, `:FloatermNew`, `:FloatermNext`, `:FloatermPrev`

### Language Support

#### 🔧 **LSP & Mason** - Language Servers
- **Plugins**: 
  - [mason.nvim](https://github.com/williamboman/mason.nvim) - Package manager for LSP servers
  - [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) - Bridge between mason and lspconfig
- **Installed Language Servers**:
  - `lua_ls` - Lua
  - `ts_ls` - TypeScript/JavaScript
  - `html` - HTML
  - `clangd` - C/C++
  - `svelte` - Svelte
  - `emmet_ls` - Emmet (HTML/CSS abbreviations)
- **Keybindings**:
  - `gd` - Go to definition
  - `dia` - Open diagnostic float
- **Commands**: `:Mason`, `:MasonInstall <package>`, `:MasonUpdate`, `:lua vim.lsp.buf.hover()`, `:lua vim.lsp.buf.references()`, `:lua vim.lsp.buf.rename()`, `:lua vim.lsp.buf.code_action()`

#### ⚡ **nvim-cmp** - Auto-completion
- **Plugin**: [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- **Description**: Completion engine with LSP, snippets, buffer, and path sources
- **Dependencies**: LuaSnip, friendly-snippets, cmp sources
- **Keybindings** (in Insert mode):
  - `<C-Space>` - Trigger completion
  - `<CR>` - Confirm selection
  - `<C-e>` - Abort completion
  - `<C-b>` / `<C-f>` - Scroll documentation
- **Sources**: LSP, LuaSnip, Buffer text, File paths

#### 🎨 **Treesitter** - Syntax Highlighting
- **Plugin**: [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- **Description**: Advanced syntax highlighting and code understanding
- **Supported Languages**: Lua, Go, JavaScript, TypeScript, TSX, HTML, JSON, Markdown, C, Svelte
- **Commands**: `:TSInstall <language>`, `:TSUpdate`, `:TSUninstall <language>`

#### 🐛 **nvim-dap** - Debugging
- **Plugin**: [nvim-dap](https://github.com/mfussenegger/nvim-dap)
- **Description**: Debug Adapter Protocol client
- **Extensions**: nvim-dap-ui, nvim-dap-go, mason-nvim-dap
- **Debuggers**: Delve (Go), js-debug-adapter (JS/TS)
- **Keybindings**:
  - `<leader>dt` - Toggle DAP UI
  - `<leader>db` - Toggle breakpoint
  - `<leader>dc` - Continue/Start debugging
  - `<leader>do` - Step over
  - `<leader>di` - Step into
  - `<leader>du` - Step out
  - `<leader>dr` - Open REPL
  - `<leader>dl` - Run last configuration
  - `<leader>dX` - Terminate debug session
- **Configurations**: Attach to Node process, Launch Chrome, Launch Node file, Launch compiled TS app

#### ✨ **Emmet** - HTML/CSS Abbreviations
- **Plugin**: emmet-ls (Language Server)
- **Description**: Expand abbreviations into HTML/CSS code through auto-completion
- **Supported File Types**: HTML, CSS, SCSS, JavaScript/JSX, TypeScript/TSX, Svelte, Vue
- **Usage**: Type abbreviations and select from completion menu (integrates with nvim-cmp)
- **Examples**:
  - `div.container` → `<div class="container"></div>`
  - `ul>li*3` → Creates unordered list with 3 items
  - `div#header>nav>ul>li*4>a` → Complex nested structure
  - `!` → Full HTML5 boilerplate
  - `m10` → `margin: 10px;` (CSS)
- **Trigger**: Appears automatically in completion menu, or press `<C-Space>` to trigger
- **Confirm**: Press `<CR>` to expand abbreviation

### Code Quality

#### ✨ **Conform** - Code Formatting
- **Plugin**: [conform.nvim](https://github.com/stevearc/conform.nvim)
- **Description**: Format on save with language-specific formatters
- **Formatters**:
  - Lua: `stylua`
  - JavaScript/TypeScript/React: `prettierd`, `prettier`
  - Svelte: `prettierd`, `prettier`
  - C: `clang-format`
- **Behavior**: Auto-format on save (500ms timeout)
- **Command**: `:lua require("conform").format()`

#### 💬 **Comment.nvim** - Smart Commenting
- **Plugin**: [Comment.nvim](https://github.com/numToStr/Comment.nvim)
- **Description**: Smart and powerful commenting
- **Keybindings**:
  - `gcc` - Toggle line comment
  - `gbc` - Toggle block comment
  - `gc{motion}` - Line comment with motion (e.g., `gcip`)
  - `gb{motion}` - Block comment with motion
  - Visual mode: `gc` / `gb`

#### 🔲 **indent-blankline** - Indent Guides
- **Plugin**: [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- **Description**: Shows indent guides for better code readability
- **Configuration**: Subtle passive color, scope highlighting disabled

#### 🔄 **nvim-autopairs** - Auto Pairs
- **Plugin**: [nvim-autopairs](https://github.com/windwp/nvim-autopairs)
- **Description**: Automatically close brackets, quotes, and pairs
- **Features**: Auto-close `()`, `[]`, `{}`, `""`, `''`, integrated with completion

#### 📐 **nvim-ufo** - Code Folding
- **Plugin**: [nvim-ufo](https://github.com/kevinhwang91/nvim-ufo)
- **Description**: Modern folding with LSP support
- **Keybindings**:
  - `zo` - Open fold
  - `zc` - Close fold
  - `za` - Toggle fold
  - `zR` - Open all folds
  - `zM` - Close all folds
- **Configuration**: Fold level 99 (all open by default)

### Git Integration

#### 🔀 **Gitsigns** - Git Integration
- **Plugin**: [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- **Description**: Git decorations and operations
- **Features**: Inline signs for changes, hunks, blame
- **Commands**: `:Gitsigns stage_hunk`, `:Gitsigns reset_hunk`, `:Gitsigns preview_hunk`, `:Gitsigns blame_line`, `:Gitsigns diffthis`

### UI Enhancements

#### 📊 **Lualine** - Status Line
- **Plugin**: [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- **Description**: Fast and customizable statusline
- **Configuration**: Theme set to `solarized_dark`, showing relative file path
- **Features**: Mode indicator, Git branch, file path, diagnostics, cursor position

#### 🎭 **Alpha** - Dashboard
- **Plugin**: [alpha-nvim](https://github.com/goolord/alpha-nvim)
- **Description**: Custom greeting screen
- **Menu Options**:
  - `n` - New file
  - `f` - Find files
  - `w` - Find word (live grep)
  - `r` - Recent files
  - `q` - Quit

#### 🎨 **Colorschemes** - Multiple Themes
- **Plugins**:
  - [mellifluous.nvim](https://github.com/ramojus/mellifluous.nvim) - Base theme plugin
  - [catppuccin](https://github.com/catppuccin/nvim) - Catppuccin theme (mocha, latte, frappe, macchiato)
  - [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) - Tokyo Night theme
  - [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) - Gruvbox theme
  - [rose-pine](https://github.com/rose-pine/neovim) - Rose Pine theme
  - [nord.nvim](https://github.com/shaunsingh/nord.nvim) - Nord theme
  - [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim) - Kanagawa theme
  - [nightfox.nvim](https://github.com/EdenEast/nightfox.nvim) - Nightfox theme
  - [solarized.nvim](https://github.com/maxmx03/solarized.nvim) - Solarized theme
  - [onedark.nvim](https://github.com/navarasu/onedark.nvim) - One Dark theme
- **Default Theme**: Nightfox
- **Switch Themes**: `:Telescope colorscheme` (preview all themes)
- **Set Default**: Edit `lua/plugins/mellifulous.lua` and change `vim.cmd.colorscheme('...')`

---

## ⌨️ Keybindings

### Leader Key
**Leader**: `Space`

### Core Navigation
| Key | Action |
|-----|--------|
| `<C-h>` | Move to left window |
| `<C-j>` | Move to down window |
| `<C-k>` | Move to up window |
| `<C-l>` | Move to right window |

### File Operations
| Key | Action |
|-----|--------|
| `<leader>e` | Toggle file explorer (Neo-tree) |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search in files) |
| `<leader>fb` | Browse buffers |
| `<leader>fh` | Help tags |

### Terminal
| Key | Action |
|-----|--------|
| `<C-;>` | Toggle floating terminal |
| `<Esc>` (in terminal) | Exit insert mode |

### LSP
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `dia` | Open diagnostic float |

### Completion (Insert mode)
| Key | Action |
|-----|--------|
| `<C-Space>` | Trigger completion |
| `<CR>` | Confirm selection |
| `<C-e>` | Abort completion |
| `<C-b>` / `<C-f>` | Scroll docs |

### Debugging
| Key | Action |
|-----|--------|
| `<leader>dt` | Toggle DAP UI |
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | Continue/Start |
| `<leader>do` | Step over |
| `<leader>di` | Step into |
| `<leader>du` | Step out |
| `<leader>dr` | Open REPL |
| `<leader>dl` | Run last |
| `<leader>dX` | Terminate |

### Commenting
| Key | Action |
|-----|--------|
| `gcc` | Toggle line comment |
| `gbc` | Toggle block comment |
| `gc{motion}` | Comment with motion |

### Code Folding
| Key | Action |
|-----|--------|
| `zo` | Open fold |
| `zc` | Close fold |
| `za` | Toggle fold |
| `zR` | Open all folds |
| `zM` | Close all folds |

### Visual Mode
| Key | Action |
|-----|--------|
| `<` | Decrease indent (stay in visual) |
| `>` | Increase indent (stay in visual) |

### Other
| Key | Action |
|-----|--------|
| `<leader>h` | Clear search highlights |

---

## 🛠️ Language Configuration

### Supported Languages
- **Lua**: LSP (lua_ls), Formatter (stylua), Tab width: 4
- **JavaScript/TypeScript**: LSP (ts_ls), Debugger (js-debug-adapter), Formatter (prettier), Tab width: 2
- **Svelte**: LSP (svelte), Formatter (prettier), Tab width: 2
- **HTML**: LSP (html), Emmet support
- **CSS/SCSS**: Emmet support
- **C/C++**: LSP (clangd), Formatter (clang-format)
- **Emmet**: Works in HTML, CSS, JS/TS/React, Svelte, Vue

### LSP Configurations
Custom LSP configurations are stored in the `lsp/` directory:
- `lsp/lua_ls.lua` - Lua language server config
- `lsp/ts_ls.lua` - TypeScript/JavaScript with custom handlers
- `lsp/svelte.lua` - Svelte language server config
- `lsp/html.lua` - HTML language server
- `lsp/clangd.lua` - C/C++ language server
- `lsp/emmet_ls.lua` - Emmet abbreviation expansion

### Filetype-Specific Settings
Located in `after/ftplugin/`:
- `lua.lua` - Lua-specific tab settings (4 spaces)
- `javascript.lua` - JavaScript-specific tab settings (2 spaces)
- `svelte.lua` - Svelte-specific tab settings (2 spaces)
- `c.lua` - C-specific settings

---

## 📁 Directory Structure

```
~/.config/nvim/
├── init.lua                          # Entry point, loads config
├── lazy-lock.json                    # Plugin versions lock file
├── lazyvim.json                      # LazyVim configuration
├── README.md                         # This file (comprehensive guide)
├── KEYBINDINGS_CHEATSHEET.md         # Quick keybindings reference
│
├── lsp/                              # LSP server configurations
│   ├── clangd.lua                    # C/C++ LSP config
│   ├── emmet_ls.lua                  # Emmet LSP config
│   ├── html.lua                      # HTML LSP config
│   ├── lua_ls.lua                    # Lua LSP config
│   ├── svelte.lua                    # Svelte LSP config
│   └── ts_ls.lua                     # TypeScript/JavaScript LSP config
│
├── lua/
│   ├── config/                       # Core configuration
│   │   ├── init.lua                  # Lazy.nvim bootstrap
│   │   ├── globals.lua               # Global variables (leader keys)
│   │   ├── keymaps.lua               # Global keybindings
│   │   ├── lsp.lua                   # LSP setup and keybindings
│   │   ├── options.lua               # Editor options (tabs, line numbers, etc.)
│   │   └── autocmd.lua               # Auto commands (terminal behavior)
│   │
│   ├── plugins/                      # Plugin configurations (one file per plugin)
│   │   ├── alpha.lua                 # Dashboard
│   │   ├── comment.lua               # Commenting
│   │   ├── conform.lua               # Formatting
│   │   ├── gitsigns.lua              # Git integration
│   │   ├── indent-blankline.lua      # Indent guides
│   │   ├── lualine.lua               # Status line
│   │   ├── mason.lua                 # LSP package manager
│   │   ├── mellifuous.lua            # Main colorscheme config
│   │   ├── additional-colorschemes.lua # Extra colorschemes
│   │   ├── neo-tree.lua              # File explorer
│   │   ├── nvim-autopairs.lua        # Auto pairs
│   │   ├── nvim-cmp.lua              # Completion
│   │   ├── nvim-dap.lua              # Debugging
│   │   ├── nvim-treesitter.lua       # Syntax highlighting
│   │   ├── nvim-ufo.lua              # Code folding
│   │   ├── telescope.lua             # Fuzzy finder
│   │   └── vim-floaterm.lua          # Terminal
│   │
│   └── utils/                        # Utility functions
│       └── keyMapper.lua             # Keybinding helper function
│
└── after/
    └── ftplugin/                     # Filetype-specific settings
        ├── c.lua                     # C settings
        ├── javascript.lua            # JavaScript settings
        ├── lua.lua                   # Lua settings
        └── svelte.lua                # Svelte settings
```

---

## 📋 Requirements

### Essential
- **Neovim** v0.11.0 or later
- **Git** (for plugin management)
- **ripgrep** (for Telescope live_grep)
  ```bash
  # macOS
  brew install ripgrep
  
  # Ubuntu/Debian
  sudo apt install ripgrep
  ```

### Optional but Recommended
- **Node.js** (for TypeScript LSP and debugger)
- **Go** (for gopls and delve debugger)
- **A Nerd Font** (for icons in file explorer and statusline)
  - Download from [Nerd Fonts](https://www.nerdfonts.com/)
  - Recommended: JetBrainsMono Nerd Font, FiraCode Nerd Font

### Language-Specific Tools
Installed automatically via Mason when needed:
- `lua-language-server` (Lua)
- `typescript-language-server` (JS/TS)
- `svelte-language-server` (Svelte)
- `html-lsp` (HTML)
- `clangd` (C/C++)
- `emmet-ls` (Emmet abbreviations)
- `stylua` (Lua formatter)
- `prettierd` / `prettier` (JS/TS/Svelte formatter)
- `clang-format` (C formatter)
- `js-debug-adapter` (JS/TS debugger)

---

## 🚀 Installation

### 1. Backup Existing Config
```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
```

### 2. Clone This Config
```bash
git clone <your-repo-url> ~/.config/nvim
```

### 3. Start Neovim
```bash
nvim
```

Lazy.nvim will automatically:
- Install itself on first run
- Install all plugins
- Compile Treesitter parsers

### 4. Install LSP Servers
```vim
:Mason
```
Press `i` to install packages, or they'll be auto-installed when you open relevant files.

### 5. Update Everything
```vim
:Lazy sync
:TSUpdate
:MasonUpdate
```

---

## 📖 Usage Tips

### Quick Workflows

**Opening Files:**
1. `<leader>ff` - Find by name
2. `<leader>fg` - Search by content
3. `<leader>e` - Browse in file tree
4. `<leader>fb` - Switch between open buffers

**Code Navigation:**
1. `gd` - Jump to definition
2. `:lua vim.lsp.buf.references()` - Find all references
3. `:lua vim.lsp.buf.hover()` - View documentation
4. `:lua vim.lsp.buf.code_action()` - Show code actions

**Debugging:**
1. `<leader>db` - Set breakpoint on current line
2. `<leader>dc` - Start debugging
3. `<leader>do` / `<leader>di` - Step over/into
4. `<leader>dt` - Toggle debug UI

**Git Workflow:**
1. `:Gitsigns preview_hunk` - Preview changes
2. `:Gitsigns stage_hunk` - Stage specific changes
3. `:Gitsigns blame_line` - See who changed this line

**Theme Switching:**
1. `:Telescope colorscheme` - Preview all themes
2. Arrow keys to browse, Enter to select
3. Edit `lua/plugins/mellifulous.lua` to set permanent default

**Emmet Workflow:**
1. Type abbreviation: `div.container>h1+p`
2. Wait for completion menu or press `<C-Space>`
3. Select Emmet expansion from completion
4. Press `<CR>` to expand into full HTML

### Common Commands

```vim
" Plugin Management
:Lazy                    " Open Lazy.nvim UI
:Lazy sync              " Update all plugins
:Lazy clean             " Remove unused plugins

" LSP
:Mason                  " Open Mason UI
:LspInfo                " Show LSP status
:lua vim.lsp.buf.format() " Format current buffer

" Treesitter
:TSUpdate               " Update all parsers
:TSInstall <language>   " Install specific parser

" Diagnostics
:lua vim.diagnostic.setloclist()  " List all diagnostics

" Health Check
:checkhealth            " Check Neovim health
:checkhealth telescope  " Check specific plugin
```

---

## 🎨 Customization

### Change Default Colorscheme
Edit `lua/plugins/mellifulous.lua`, line 12:
```lua
vim.cmd.colorscheme('nightfox')  -- Change to your preferred theme
```

### Add Custom Keybindings
Edit `lua/config/keymaps.lua`:
```lua
mapKey("<your-key>", "<your-command>")
```

### Modify Editor Settings
Edit `lua/config/options.lua`:
```lua
opt.tabstop = 4
opt.number = true
-- etc.
```

### Add New Plugins
Create a new file in `lua/plugins/`:
```lua
-- lua/plugins/my-plugin.lua
return {
    "author/plugin-name",
    config = function()
        -- plugin setup
    end
}
```

### Language-Specific Settings
Edit or create files in `after/ftplugin/<language>.lua`:
```lua
opt.tabstop = 4
opt.shiftwidth = 4
```

---

## 🐛 Troubleshooting

### LSP Not Working
```vim
:checkhealth           " Check for issues
:LspInfo              " Check LSP status
:Mason                " Ensure servers are installed
```

### Treesitter Errors
```vim
:TSUpdate             " Update parsers
:TSInstall! lua       " Reinstall specific parser
```

### Plugin Issues
```vim
:Lazy sync            " Sync plugins
:Lazy clean           " Remove unused plugins
:Lazy restore         " Restore from lockfile
```

### Performance Issues
- Check `:Lazy profile` for slow plugins
- Disable unused plugins by adding `enabled = false` to plugin config
- Consider lazy-loading plugins with `lazy = true`

---

## 📚 Additional Documentation

- **KEYBINDINGS_CHEATSHEET.md** - Quick reference cheatsheet for all keybindings (perfect for printing or keeping on a second monitor)

---

## 🔗 Resources

- [Neovim Documentation](https://neovim.io/doc/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [LSP Config](https://github.com/neovim/nvim-lspconfig)
- [nvim-dap](https://github.com/mfussenegger/nvim-dap)
- [Treesitter](https://github.com/nvim-treesitter/nvim-treesitter)

---

## 📝 Editor Settings Summary

| Setting | Value |
|---------|-------|
| **Default Tab Width** | 2 spaces |
| **Lua Tab Width** | 4 spaces |
| **JavaScript/Svelte Tab Width** | 2 spaces |
| **Line Numbers** | Absolute + Relative |
| **Sign Column** | Always visible |
| **Mouse Support** | Enabled |
| **Clipboard** | System clipboard |
| **Search** | Incremental, smart case |
| **Scroll Offset** | 10 lines |
| **Format on Save** | Enabled (500ms timeout) |
| **Auto Pairs** | Enabled |
| **Emmet Support** | Enabled (HTML, CSS, JS/TS, Svelte) |
| **Color Support** | 24-bit true color |

---

**Configuration Version**: 2025  
**Neovim Version**: 0.11.0+  
**Maintained by**: Jared
