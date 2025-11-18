# Neovim Configuration Guide

## Overview

This is a modern Neovim configuration built with Lua, using the `lazy.nvim` plugin manager. It's designed for development in Lua, Go, JavaScript/TypeScript, HTML, and C.

**Leader Key**: `Space` (both global and local leader)

---

## Table of Contents

1. [Core Keybindings](#core-keybindings)
2. [Plugin Commands](#plugin-commands)
   - [File Explorer (Neo-tree)](#file-explorer-neo-tree)
   - [Fuzzy Finder (Telescope)](#fuzzy-finder-telescope)
   - [Terminal (FloaTerm)](#terminal-floaterm)
   - [LSP (Language Server Protocol)](#lsp-language-server-protocol)
   - [Completion (nvim-cmp)](#completion-nvim-cmp)
   - [Debugging (nvim-dap)](#debugging-nvim-dap)
   - [Git (Gitsigns)](#git-gitsigns)
   - [Comments (Comment.nvim)](#comments-commentnvim)
   - [Code Folding (nvim-ufo)](#code-folding-nvim-ufo)
   - [Formatting (Conform)](#formatting-conform)
3. [Language-Specific Settings](#language-specific-settings)
4. [Editor Settings](#editor-settings)

---

## Core Keybindings

### Window Navigation
- `<C-h>` - Move to left window
- `<C-j>` - Move to down window
- `<C-k>` - Move to up window
- `<C-l>` - Move to right window

### Visual Mode
- `<` - Decrease indent (and stay in visual mode)
- `>` - Increase indent (and stay in visual mode)

### Search
- `<leader>h` - Clear search highlights

### Diagnostics
- `dia` - Open diagnostic float window

### Terminal Mode
- `<Esc>` - Exit insert mode in terminal (returns to normal mode)

---

## Plugin Commands

### File Explorer (Neo-tree)

**Keybinding**: `<leader>e`

**Description**: Toggle the file tree explorer

**Available Commands**:
```vim
:Neotree toggle          " Toggle file tree
:Neotree show            " Show file tree
:Neotree close           " Close file tree
:Neotree reveal          " Reveal current file in tree
:Neotree focus           " Focus file tree
:Neotree float           " Open in floating window
:Neotree left            " Open on left side
:Neotree right           " Open on right side
:Neotree top             " Open on top
:Neotree bottom          " Open on bottom
```

**Within Neo-tree**:
- `a` - Add file/directory
- `d` - Delete file/directory
- `r` - Rename file/directory
- `c` - Copy file/directory
- `m` - Move file/directory
- `y` - Copy name/path to clipboard
- `<Space>` - Toggle node (expand/collapse)
- `<CR>` - Open file
- `<C-v>` - Open in vertical split
- `<C-x>` - Open in horizontal split
- `<C-t>` - Open in new tab
- `P` - Toggle preview
- `R` - Refresh tree
- `.` - Toggle hidden files
- `H` - Toggle hidden files
- `?` - Show help

---

### Fuzzy Finder (Telescope)

**Keybindings**:
- `<leader>ff` - Find files
- `<leader>fg` - Live grep (search in files)
- `<leader>fb` - Browse open buffers
- `<leader>fh` - Search help tags

**Available Commands**:
```vim
:Telescope find_files     " Find files
:Telescope live_grep      " Search text in all files
:Telescope buffers        " List open buffers
:Telescope help_tags      " Search help documentation
:Telescope oldfiles       " Recently opened files
:Telescope commands       " Available commands
:Telescope keymaps        " Show keymaps
:Telescope git_files      " Git files
:Telescope git_status     " Git status
:Telescope git_commits    " Git commits
:Telescope colorscheme    " Preview colorschemes
:Telescope lsp_references " LSP references
:Telescope lsp_definitions " LSP definitions
:Telescope diagnostics    " Show diagnostics
```

**Within Telescope**:
- `<C-n>` / `<C-j>` - Next item
- `<C-p>` / `<C-k>` - Previous item
- `<CR>` - Select item
- `<C-x>` - Open in horizontal split
- `<C-v>` - Open in vertical split
- `<C-t>` - Open in new tab
- `<C-u>` - Scroll preview up
- `<C-d>` - Scroll preview down
- `<Esc>` - Close Telescope
- `<C-c>` - Close Telescope

---

### Terminal (FloaTerm)

**Keybinding**: `<C-;>` (Control + Semicolon)

**Description**: Toggle floating terminal

**Available Commands**:
```vim
:FloatermNew              " Create new floating terminal
:FloatermToggle           " Toggle terminal visibility
:FloatermPrev             " Switch to previous terminal
:FloatermNext             " Switch to next terminal
:FloatermKill             " Close current terminal
```

---

### LSP (Language Server Protocol)

**Supported Languages**:
- Lua (lua_ls)
- Go (gopls)
- TypeScript/JavaScript (ts_ls)
- HTML (html)
- C/C++ (clangd)

**Keybindings**:
- `gd` - Go to definition

**Available Commands**:
```vim
:lua vim.lsp.buf.hover()                    " Show hover information
:lua vim.lsp.buf.definition()               " Go to definition
:lua vim.lsp.buf.declaration()              " Go to declaration
:lua vim.lsp.buf.implementation()           " Go to implementation
:lua vim.lsp.buf.type_definition()          " Go to type definition
:lua vim.lsp.buf.references()               " Find references
:lua vim.lsp.buf.rename()                   " Rename symbol
:lua vim.lsp.buf.code_action()              " Show code actions
:lua vim.lsp.buf.format()                   " Format document
:lua vim.lsp.buf.signature_help()           " Show signature help
:lua vim.diagnostic.open_float()            " Open diagnostic float
:lua vim.diagnostic.goto_next()             " Go to next diagnostic
:lua vim.diagnostic.goto_prev()             " Go to previous diagnostic
:lua vim.diagnostic.setloclist()            " Set location list with diagnostics
```

**TypeScript Specific**:
```vim
:LspTypescriptSourceAction   " Show TypeScript source actions (organize imports, etc.)
```

---

### Completion (nvim-cmp)

**Description**: Auto-completion with LSP, snippets, buffer, and path sources

**Keybindings** (in Insert mode):
- `<C-b>` - Scroll documentation up
- `<C-f>` - Scroll documentation down
- `<C-Space>` - Trigger completion manually
- `<C-e>` - Abort completion
- `<CR>` - Confirm selection
- `<Tab>` - Next completion item
- `<S-Tab>` - Previous completion item

**Sources**:
- LSP completions
- LuaSnip snippets
- Buffer text
- File paths

---

### Debugging (nvim-dap)

**Description**: Debug Adapter Protocol support for Go and JavaScript/TypeScript

**Keybindings**:
- `<leader>dt` - Toggle DAP UI
- `<leader>db` - Toggle breakpoint
- `<leader>dc` - Continue execution
- `<leader>do` - Step over
- `<leader>di` - Step into
- `<leader>du` - Step out
- `<leader>dr` - Open REPL
- `<leader>dl` - Run last debug configuration
- `<leader>dX` - Terminate debug session

**Available Commands**:
```vim
:DapToggleBreakpoint      " Toggle breakpoint at current line
:DapContinue              " Start or continue debugging
:DapStepOver              " Step over
:DapStepInto              " Step into
:DapStepOut               " Step out
:DapTerminate             " Terminate debug session
```

**Debug Configurations**:

*Go*:
- Automatically configured via dap-go

*JavaScript/TypeScript*:
- Node: Attach to Process (Port Prompt)
- Chrome: Launch Client (http://localhost:3000)
- Node: Launch Current File (CLI)
- Node: Launch Compiled TS App (dist/index.js)
- Node: Launch JS File (Prompt)

---

### Git (Gitsigns)

**Description**: Git integration with inline signs for changes

**Available Commands**:
```vim
:Gitsigns stage_hunk              " Stage current hunk
:Gitsigns reset_hunk              " Reset current hunk
:Gitsigns stage_buffer            " Stage entire buffer
:Gitsigns undo_stage_hunk         " Undo stage hunk
:Gitsigns reset_buffer            " Reset entire buffer
:Gitsigns preview_hunk            " Preview hunk changes
:Gitsigns blame_line              " Show git blame for line
:Gitsigns toggle_current_line_blame " Toggle inline blame
:Gitsigns diffthis                " Show diff
:Gitsigns toggle_deleted          " Toggle deleted lines
```

**Default Keybindings** (if configured):
- `]c` - Next hunk
- `[c` - Previous hunk
- `<leader>hs` - Stage hunk
- `<leader>hr` - Reset hunk
- `<leader>hS` - Stage buffer
- `<leader>hu` - Undo stage hunk
- `<leader>hR` - Reset buffer
- `<leader>hp` - Preview hunk
- `<leader>hb` - Blame line
- `<leader>tb` - Toggle blame
- `<leader>hd` - Diff this
- `<leader>td` - Toggle deleted

---

### Comments (Comment.nvim)

**Description**: Smart commenting plugin

**Keybindings**:

*Normal mode*:
- `gcc` - Toggle line comment
- `gbc` - Toggle block comment
- `gc{motion}` - Toggle line comment with motion (e.g., `gcip` for paragraph)
- `gb{motion}` - Toggle block comment with motion

*Visual mode*:
- `gc` - Toggle line comment
- `gb` - Toggle block comment

---

### Code Folding (nvim-ufo)

**Description**: Modern folding with LSP support

**Keybindings**:
- `zR` - Open all folds
- `zM` - Close all folds
- `zo` - Open fold at cursor
- `zc` - Close fold at cursor
- `za` - Toggle fold at cursor
- `zr` - Reduce fold level by 1
- `zm` - Increase fold level by 1

**Settings**:
- Fold level: 99 (all folds open by default)
- Fold column: Hidden (0)

---

### Formatting (Conform)

**Description**: Auto-formatting on save

**Configured Formatters**:
- **Lua**: stylua
- **JavaScript/TypeScript/React**: prettierd, prettier
- **C**: clang-format

**Behavior**: Format on save enabled with 500ms timeout

**Available Commands**:
```vim
:lua require("conform").format()                    " Format current buffer
:lua require("conform").format({ async = true })    " Format asynchronously
```

---

### Package Management (Mason)

**Description**: Manages LSP servers, DAP adapters, linters, and formatters

**Installed LSP Servers**:
- lua_ls (Lua)
- ts_ls (TypeScript/JavaScript)
- gopls (Go)
- html (HTML)
- clangd (C/C++)

**Installed DAP Adapters**:
- delve (Go debugger)
- js-debug-adapter (JavaScript/TypeScript)

**Available Commands**:
```vim
:Mason                    " Open Mason UI
:MasonInstall <package>   " Install package
:MasonUninstall <package> " Uninstall package
:MasonUpdate              " Update all packages
:MasonLog                 " View Mason log
```

---

### Status Line (Lualine)

**Description**: Provides a beautiful status line at the bottom of the editor

**Features**:
- Current mode
- Git branch
- File path
- File type
- Cursor position
- Diagnostics count
- LSP status

---

### Dashboard (Alpha)

**Description**: Custom greeting screen when opening Neovim without a file

**Menu Options**:
- `n` - New file
- `f` - Find files (Telescope)
- `w` - Find word (live grep)
- `r` - Recent files
- `q` - Quit

---

### Autopairs (nvim-autopairs)

**Description**: Automatically closes brackets, quotes, and other pairs

**Features**:
- Auto-close: `()`, `[]`, `{}`, `""`, `''`, etc.
- Works with completion (nvim-cmp integration)
- Smart deletion of pairs

---

### Treesitter (nvim-treesitter)

**Description**: Advanced syntax highlighting and code understanding

**Installed Languages**:
- Lua
- Go
- JavaScript
- TypeScript
- TSX
- HTML
- JSON
- Markdown
- C

**Features**:
- Enhanced syntax highlighting
- Smart indentation
- Code navigation

**Available Commands**:
```vim
:TSInstall <language>     " Install language parser
:TSUpdate                 " Update all parsers
:TSUninstall <language>   " Uninstall language parser
:TSModuleInfo             " Show loaded modules
```

---

### Indent Guides (indent-blankline)

**Description**: Shows indent guides for better code readability

**Features**:
- Subtle indent lines
- Scope highlighting disabled
- Passive color scheme

---

## Language-Specific Settings

### Lua Files
- Tab width: 4 spaces
- Shift width: 4
- Soft tab stop: 4

### Go Files
- Tab width: 8 spaces (Go standard)
- Shift width: 8
- Soft tab stop: 8

### JavaScript/TypeScript Files
- Tab width: 2 spaces
- Shift width: 2
- Soft tab stop: 2

### C Files
- Uses after/ftplugin/c.lua (not shown, but likely similar settings)

---

## Editor Settings

### Tab/Indent (Default)
- Tab width: 2 spaces
- Shift width: 2
- Soft tab stop: 2
- Expand tabs: Yes (use spaces)
- Smart indent: Yes
- Wrap: No

### Search
- Incremental search: Yes
- Ignore case: Yes
- Smart case: Yes (case-sensitive if uppercase in search)

### Visual
- Line numbers: Yes (absolute)
- Relative line numbers: Yes
- True color support: Yes
- Sign column: Always visible
- Window borders: Rounded
- Scroll offset: 10 lines

### Other
- Encoding: UTF-8
- Command height: 1
- Mouse support: Enabled
- Clipboard: Uses system clipboard ("unnamedplus")

### Terminal Behavior
- Line numbers: Disabled in terminal
- Sign column: Hidden in terminal

---

## File Structure

```
~/.config/nvim/
├── init.lua                    # Entry point
├── lazy-lock.json              # Plugin lock file
├── lazyvim.json               # LazyVim config
├── lsp/                       # LSP server configurations
│   ├── clangd.lua
│   ├── gopls.lua
│   ├── html.lua
│   ├── lua_ls.lua
│   └── ts_ls.lua
├── lua/
│   ├── config/                # Core configuration
│   │   ├── init.lua          # Lazy.nvim bootstrap
│   │   ├── globals.lua       # Global variables
│   │   ├── keymaps.lua       # Key mappings
│   │   ├── lsp.lua           # LSP setup
│   │   ├── options.lua       # Editor options
│   │   └── autocmd.lua       # Auto commands
│   ├── plugins/               # Plugin configurations
│   │   ├── alpha.lua
│   │   ├── comment.lua
│   │   ├── conform.lua
│   │   ├── gitsigns.lua
│   │   ├── indent-blankline.lua
│   │   ├── lualine.lua
│   │   ├── mason.lua
│   │   ├── neo-tree.lua
│   │   ├── nvim-autopairs.lua
│   │   ├── nvim-cmp.lua
│   │   ├── nvim-dap.lua
│   │   ├── nvim-treesitter.lua
│   │   ├── nvim-ufo.lua
│   │   ├── telescope.lua
│   │   └── vim-floaterm.lua
│   └── utils/
│       └── keyMapper.lua     # Key mapping utility
└── after/
    └── ftplugin/             # Filetype-specific settings
        ├── c.lua
        ├── go.lua
        ├── javascript.lua
        └── lua.lua
```

---

## Quick Reference Card

### Most Common Commands

| Action | Keybinding | Command |
|--------|------------|---------|
| Toggle file tree | `<leader>e` | `:Neotree toggle` |
| Find files | `<leader>ff` | `:Telescope find_files` |
| Search in files | `<leader>fg` | `:Telescope live_grep` |
| Open buffers | `<leader>fb` | `:Telescope buffers` |
| Toggle terminal | `<C-;>` | `:FloatermToggle` |
| Go to definition | `gd` | `:lua vim.lsp.buf.definition()` |
| Clear search | `<leader>h` | `:nohlsearch` |
| Show diagnostics | `dia` | `:lua vim.diagnostic.open_float()` |
| Toggle comment | `gcc` | (Comment.nvim) |
| Format buffer | - | Auto on save |
| Toggle breakpoint | `<leader>db` | (nvim-dap) |
| Start debugging | `<leader>dc` | (nvim-dap) |

---

## Tips & Tricks

1. **Quick File Navigation**: Use `<leader>ff` to quickly open files, `<leader>fg` to search content
2. **Multi-Window Workflow**: Use `<C-h/j/k/l>` for seamless window navigation
3. **Code Folding**: Use `za` to toggle folds, `zR` to open all, `zM` to close all
4. **Terminal Integration**: Press `<C-;>` for a floating terminal, `<Esc>` to return to normal mode
5. **LSP Actions**: Hover over symbols and use `:lua vim.lsp.buf.hover()` for documentation
6. **Debugging**: Set breakpoints with `<leader>db`, start with `<leader>dc`, step through with `<leader>do/i/u`
7. **Git Integration**: Use `:Gitsigns` commands to stage, reset, and preview changes
8. **Package Management**: Use `:Mason` to install/update language servers and tools

---

## Customization

To customize this configuration:

1. **Add new keybindings**: Edit `lua/config/keymaps.lua`
2. **Change editor settings**: Edit `lua/config/options.lua`
3. **Add new plugins**: Create a new file in `lua/plugins/`
4. **Modify LSP settings**: Edit files in `lsp/` directory
5. **Language-specific settings**: Add/edit files in `after/ftplugin/`

---

## Requirements

- Neovim v0.11.0 or later
- ripgrep (for Telescope live_grep)
- Node.js (for TypeScript LSP and debugger)
- Go (for gopls and delve)
- A Nerd Font (optional, for icons)

---

## Troubleshooting

### LSP not working
```vim
:lua print(vim.inspect(vim.lsp.get_clients()))  " Check active LSP clients
:Mason                                           " Check if servers are installed
:checkhealth                                     " Run health check
```

### Plugin issues
```vim
:Lazy                  " Open Lazy.nvim UI
:Lazy sync            " Sync plugins
:Lazy clean           " Clean unused plugins
:Lazy update          " Update all plugins
```

### Check logs
```vim
:messages             " View Neovim messages
:MasonLog             " View Mason log
```

---

## Resources

- [Neovim Documentation](https://neovim.io/doc/)
- [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [LSP Config](https://github.com/neovim/nvim-lspconfig)
- [nvim-dap](https://github.com/mfussenegger/nvim-dap)

---

**Configuration Version**: Based on current setup at `/Users/Jared/.config/nvim`

