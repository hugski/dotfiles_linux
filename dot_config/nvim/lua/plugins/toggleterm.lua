return {
    'akinsho/toggleterm.nvim',
    version = "*",
    config = function()
        require("toggleterm").setup({
            -- 开启快捷键（默认为 Ctrl + \）
            open_mapping = [[<c-\>]],

            -- 默认进入插入模式
            start_in_insert = true,

            -- 始终在切换时保留之前的终端会话
            persist_size = true,

            -- 设置为浮动模式
            direction = 'float',

            -- 关闭时自动清理终端（可选，如果想常驻后台则设为 false）
            close_on_exit = true,

            -- 浮动窗口样式
            float_opts = {
                border = 'curved', -- 边框样式：'single' | 'double' | 'shadow' | 'curved'
                winblend = 50,     -- 透明度 (0-100)
                highlights = {
                    border = "Normal",
                    background = "Normal",
                },
            },
        })

        -- 自定义终端内的快捷键
        function _G.set_terminal_keymaps()
            local opts = { buffer = 0 }
            -- Esc 键退出终端模式（回到 Normal 模式）
            vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts)
            -- 使用 Ctrl + hjkl 在分屏间切换（如果不仅是浮动模式有用）
            vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], opts)
            -- 再次按快捷键关闭终端
            vim.keymap.set('t', '<C-\\>', [[<C-\><C-n><Cmd>ToggleTerm<CR>]], opts)
        end

        -- 仅在 toggleterm 打开时应用这些快捷键
        vim.api.nvim_create_autocmd("TermOpen", {
            pattern = "term://*toggleterm#*",
            callback = function()
                set_terminal_keymaps()
            end,
        })
    end
}
