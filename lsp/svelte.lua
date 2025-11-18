-- https://github.com/neovim/nvim-lspconfig/blob/master/lua/lspconfig/configs/svelte.lua
return {
    cmd = { 'svelteserver', '--stdio' },
    filetypes = { 'svelte' },
    root_markers = { 'package.json', '.git' },
}

