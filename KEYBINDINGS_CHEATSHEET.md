# Neovim Keybindings Cheatsheet

**Leader Key**: `Space`

## Core Navigation

| Key | Action |
|-----|--------|
| `<C-h>` | Move to left window |
| `<C-j>` | Move to down window |
| `<C-k>` | Move to up window |
| `<C-l>` | Move to right window |

## File Explorer (Neo-tree)

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle file tree |

**Inside Neo-tree:**
- `a` - Add file/directory
- `d` - Delete
- `r` - Rename
- `c` - Copy
- `m` - Move
- `<CR>` - Open file
- `<C-v>` - Open in vertical split
- `<C-x>` - Open in horizontal split
- `?` - Show help

## Fuzzy Finder (Telescope)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search in files) |
| `<leader>fb` | Browse buffers |
| `<leader>fh` | Help tags |

**Inside Telescope:**
- `<C-n>` / `<C-p>` - Next/Previous item
- `<CR>` - Select
- `<C-x>` - Horizontal split
- `<C-v>` - Vertical split
- `<Esc>` - Close

## Terminal

| Key | Action |
|-----|--------|
| `<C-;>` | Toggle floating terminal |
| `<Esc>` | Exit insert mode (in terminal) |

## LSP (Language Server)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `dia` | Open diagnostic float |

**Commands:**
```vim
:lua vim.lsp.buf.hover()
:lua vim.lsp.buf.references()
:lua vim.lsp.buf.rename()
:lua vim.lsp.buf.code_action()
:lua vim.lsp.buf.format()
```

## Completion (Insert Mode)

| Key | Action |
|-----|--------|
| `<C-Space>` | Trigger completion |
| `<C-e>` | Abort completion |
| `<CR>` | Confirm selection |
| `<C-b>` | Scroll docs up |
| `<C-f>` | Scroll docs down |

## Emmet (HTML/CSS Abbreviations)

**File Types:** HTML, CSS, SCSS, JavaScript/JSX, TypeScript/TSX, Svelte, Vue

**Usage:** Type abbreviation → appears in completion menu → press `<CR>` to expand

| Abbreviation | Expands To |
|--------------|------------|
| `div.container` | `<div class="container"></div>` |
| `ul>li*3` | Unordered list with 3 items |
| `div#header>nav>ul>li*4>a` | Complex nested structure |
| `input[type="text"]` | Input with attributes |
| `!` | Full HTML5 boilerplate |
| `m10` | `margin: 10px;` (CSS) |
| `p20` | `padding: 20px;` (CSS) |
| `flex` | `display: flex;` (CSS) |

**Trigger:** Type abbreviation, wait for completion menu, or press `<C-Space>`

## Debugging (DAP)

| Key | Action |
|-----|--------|
| `<leader>dt` | Toggle DAP UI |
| `<leader>db` | Toggle breakpoint |
| `<leader>dc` | Continue |
| `<leader>do` | Step over |
| `<leader>di` | Step into |
| `<leader>du` | Step out |
| `<leader>dr` | Open REPL |
| `<leader>dl` | Run last |
| `<leader>dX` | Terminate |

## Comments

| Key | Action |
|-----|--------|
| `gcc` | Toggle line comment |
| `gbc` | Toggle block comment |
| `gc{motion}` | Comment with motion |

**Visual Mode:**
- `gc` - Toggle line comment
- `gb` - Toggle block comment

## Code Folding

| Key | Action |
|-----|--------|
| `zo` | Open fold |
| `zc` | Close fold |
| `za` | Toggle fold |
| `zR` | Open all folds |
| `zM` | Close all folds |

## Visual Mode

| Key | Action |
|-----|--------|
| `<` | Decrease indent (stay in visual) |
| `>` | Increase indent (stay in visual) |

## Other

| Key | Action |
|-----|--------|
| `<leader>h` | Clear search highlights |

---

## Common Commands

```vim
" File Explorer
:Neotree toggle
:Neotree reveal

" Fuzzy Finder
:Telescope find_files
:Telescope live_grep
:Telescope buffers
:Telescope oldfiles

" Terminal
:FloatermToggle
:FloatermNew

" LSP
:lua vim.lsp.buf.hover()
:lua vim.lsp.buf.definition()
:lua vim.lsp.buf.references()
:lua vim.lsp.buf.rename()
:lua vim.lsp.buf.code_action()

" Git
:Gitsigns preview_hunk
:Gitsigns blame_line
:Gitsigns stage_hunk
:Gitsigns reset_hunk

" Package Manager
:Mason
:Lazy

" Treesitter
:TSInstall <language>
:TSUpdate

" Formatting (auto on save)
:lua require("conform").format()
```

---

## Quick Workflows

### Opening a File
1. `<leader>ff` - Find file by name
2. `<leader>fg` - Search by content
3. `<leader>e` - Browse in file tree

### Debugging
1. `<leader>db` - Set breakpoint
2. `<leader>dc` - Start debugging
3. `<leader>do` - Step over
4. `<leader>dt` - Toggle debug UI

### Code Navigation
1. `gd` - Go to definition
2. `:lua vim.lsp.buf.references()` - Find references
3. `:lua vim.lsp.buf.hover()` - View documentation

### Git Workflow
1. `:Gitsigns preview_hunk` - Preview changes
2. `:Gitsigns stage_hunk` - Stage changes
3. `:Gitsigns blame_line` - See who changed this

### Emmet Expansion
1. Type abbreviation: `div.hero>h1{Title}+p{Subtitle}`
2. Wait for completion menu or press `<C-Space>`
3. Select Emmet expansion from menu
4. Press `<CR>` to expand into full HTML/CSS

---

*For detailed documentation, see README.md*

