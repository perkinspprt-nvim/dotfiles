-- MAIN CONFIG FILE
-- navigate sections using -! in the search function.

--[[  TODO:

- [x] Basic LSP
- [x] Basic Auto-compelete
- [x] Mini.nvim setup -> surround, extra, clue, comments
- [ ] Obsidian / mrkdown setup
- [ ] Learn keymaps for Surround & Comment
- [ ] autocmd -> rm Line numbers in Help files & .md

--]]

require "opts"
require "autocmd"
require "keymaps"
require "misc"

--! vim.pack (plugin management.)
-- For help leader + h "vim.pack'
vim.pack.add({
        { src = "https://github.com/RRethy/base16-nvim" },
        { src = "https://github.com/stevearc/oil.nvim" },
        { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
        { src = "https://github.com/echasnovski/mini.pick" },
        { src = "https://github.com/neovim/nvim-lspconfig" },
        { src = "https://github.com/mason-org/mason.nvim" },
        { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
        { src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
        { src = "https://github.com/L3MON4D3/LuaSnip" },
        { src = "https://github.com/rafamadriz/friendly-snippets" },
        { src = "https://github.com/Saghen/blink.cmp",                         version = "*1.*" },
        { src = "https://github.com/echasnovski/mini.surround" },
        { src = "https://github.com/echasnovski/mini.comment" },
        { src = "https://github.com/echasnovski/mini.icons" },
        { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
        --        { src = "https://github.com/chomosuke/typst-preview.nvim" }
})

--require "nvim-lspconfig".setup() *THROWS ERROR*
require "mini.pick".setup()
require "oil".setup()
require "nvim-treesitter.configs".setup({
        ensure_installed = { "svelte", "typescript", "javascript", "go", "elixir", "python" },
        highlight = { enable = true }
})
require "mini.surround".setup()
require "mini.comment".setup()
require "mini.icons".setup()
MiniIcons.mock_nvim_web_devicons()
require('render-markdown').setup({
        completions = {
                lsp = { enabled = true },
                blink = { enabled = true }
        },
})

--! Colorscheme
vim.opt.termguicolors = true
require('base16-colorscheme').setup({
        base00 = '#151515', -- background
        base01 = '#1a1a1a', -- darker bg (statuslines, etc.)
        base02 = '#2a2a2a', -- selection bg
        base03 = '#666666', -- comments (more visible)
        base04 = '#aaaaaa', -- dark fg (line numbers, etc.)
        base05 = '#cecccc', -- default fg (text)
        base06 = '#bfbfbf', -- light fg
        base07 = '#e0e0e0', -- lighter fg (unused)
        base08 = '#6fa8a8', -- variables, errors
        base09 = '#bbbbbb', -- constants
        base0A = '#a08870', -- functions
        base0B = '#af9f8a', -- strings
        base0C = '#c4aa93', -- classes/types
        base0D = '#97a09e', -- keywords
        base0E = '#b0a0a0', -- operators
        base0F = '#565454'  -- others (brackets, etc.)
})

--! LSP
require('mason').setup()           -- install stuff with :Mason
require('mason-lspconfig').setup() -- Autosetup for Mason
require('mason-tool-installer').setup({
        ensure_installed = {
                "lua_ls",
                "stylua",
                "clangd",
                "pyright",
        }
})

--! autocomplete setup
require("luasnip.loaders.from_vscode").lazy_load()
require("blink.cmp").setup({
        fuzzy = {
                implementation = "lua",
                prebuilt_binaries = { force_version = "1.6.0" },
        },
        signature = { enabled = true },
        completion = {
                documentation = { auto_show = true, auto_show_delay_ms = 500 },
                menu = {
                        auto_show = true,
                        draw = {
                                treesitter = { "lsp" },
                                columns = { { "kind_icon", "label", "label_description", gap = 1 }, { "kind" } },
                        },
                },
        },
})


---- END
