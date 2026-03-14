-- =========================
-- 基础设置
-- =========================
vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.numberwidth = 4
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
vim.opt.cursorline = true
vim.opt.splitright = true
vim.opt.splitbelow = true

-- =========================
-- lazy.nvim 安装
-- =========================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        lazypath
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "catppuccin/nvim",
        name = "catppuccin",
        config = function()
            require("catppuccin").setup({
                transparent_background = true,
            })
            vim.cmd.colorscheme("catppuccin-frappe")
        end,
    },
    -- 状态栏（轻量）
    {
        "nvim-lualine/lualine.nvim",
        config = function()
            require("lualine").setup({
                options = { theme = "catppuccin" }
            })
        end
    },

    -- 文件树
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("nvim-tree").setup()
            vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")
        end
    },

    { 'famiu/bufdelete.nvim' },
    -- 模糊搜索
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<leader>ff", builtin.find_files)
            vim.keymap.set("n", "<leader>fg", builtin.live_grep)
            vim.keymap.set("n", "<leader>b", builtin.buffers)
            vim.keymap.set("n", "<leader>g", builtin.git_files)
            vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Telescope find files" })
            vim.keymap.set("n", "<D-F>", builtin.live_grep, { desc = "Telescope live grep" })
        end
    },

    -- LSP
    {
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.config("pyright", {})
            vim.lsp.enable("pyright")

            vim.lsp.config("clangd", {})
            vim.lsp.enable("clangd")

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            -- 显式告诉 LSP，vim 是全局变量
                            globals = { "vim" },
                        },
                        workspace = {
                            -- 这种写法在 0.11 中是最标准的，指向内置 runtime
                            library = { vim.env.VIMRUNTIME },
                            checkThirdParty = false,
                        },
                    },
                },
            })
            vim.lsp.enable("lua_ls")

            vim.lsp.config("ruff", {})
            vim.lsp.enable("ruff")
        end
    },

    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {},
    },
    {
        "mikavilpas/yazi.nvim",
        event = "VeryLazy",
        keys = {
            {
                "<leader>y",
                "<cmd>Yazi<cr>",
                desc = "Open yazi at the current file",
            },
            {
                "<leader>cw",
                "<cmd>Yazi cwd<cr>",
                desc = "Open yazi in the current working directory",
            },
            {
                "<leader>yt",
                "<cmd>Yazi toggle<cr>",
                desc = "Resume the last yazi session",
            },
        },
        opts = {
            open_for_directories = false,
            keymaps = {
                show_help = "<f1>",
            },
        },
    },
    -- 自动补全
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },
        config = function()
            local cmp = require("cmp")

            cmp.setup({
                mapping = {
                    -- 1. Tab: 在菜单中向下切换
                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        else
                            fallback() -- 正常的 Tab 缩进
                        end
                    end, { 'i', 's' }),

                    -- 2. Shift + Tab: 在菜单中向上切换
                    ['<S-Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),

                    -- 1. arrow_down: 在菜单中向下切换
                    ['<Down>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        else
                            fallback() -- 正常的 Tab 缩进
                        end
                    end, { 'i', 's' }),

                    -- 2. arrow_up: 在菜单中向上切换
                    ['<Up>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),
                    -- 3. Enter (CR): 确认补全
                    ['<CR>'] = cmp.mapping.confirm({
                        -- select = true: 如果没有手动选中任何一项，按回车会自动确认列表第一个
                        -- select = false: 必须手动选中（Tab 选色）后，按回车才确认
                        select = true,
                        behavior = cmp.ConfirmBehavior.Replace,
                    }),
                },
                -- ... 其他配置 (sources, snippet 等)
                sources = {
                    { name = "nvim_lsp" },
                    { name = "buffer" },
                    { name = "path" },
                }
            })
        end
    },
    {
        'nvimdev/lspsaga.nvim',
        config = function()
            require('lspsaga').setup({})
        end,
        dependencies = {
            'nvim-tree/nvim-web-devicons', -- optional
        }
    },
    require("plugins.toggleterm"),
})

require("keymaps")
