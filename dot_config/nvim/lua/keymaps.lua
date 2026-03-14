-- ==========================================================================
-- 快捷键映射 (Keymaps)
-- ==========================================================================

local keymap = vim.keymap.set

-- 1. 单词移动 (对应你 Ghostty 中的 Alt+Left/Right)
-- Normal 模式
keymap('n', '<M-b>', 'b', { desc = 'Move word left' })
keymap('n', '<M-f>', 'w', { desc = 'Move word right' })
-- Insert 模式 (利用 <C-o> 临时切换模式)
keymap('i', '<M-b>', '<C-o>b', { desc = 'Move word left' })
keymap('i', '<M-f>', '<C-o>w', { desc = 'Move word right' })

-- 2. Home/End 移动 (对应你 Ghostty 中的 Super+Left/Right)
-- ^ 移动到行首第一个非空字符，$ 移动到行尾
keymap('n', '<Home>', '^', { desc = 'Go to line start' })
keymap('n', '<End>', '$', { desc = 'Go to line end' })
keymap('i', '<Home>', '<C-o>^', { desc = 'Go to line start' })
keymap('i', '<End>', '<C-o>$', { desc = 'Go to line end' })

-- 3. PageUp/PageDown (对应你 Ghostty 中的 Super+Up/Down)
-- <C-b> 是向上翻页，<C-f> 是向下翻页
keymap({ 'n', 'i' }, '<PageUp>', '<C-b>', { desc = 'Page Up' })
keymap({ 'n', 'i' }, '<PageDown>', '<C-f>', { desc = 'Page Down' })

-- 4. 可视模式缩进并自动重选 (解决缩进后选区消失问题)
keymap('v', '<', '<gv', { desc = 'Unindent and reselect' })
keymap('v', '>', '>gv', { desc = 'Indent and reselect' })

keymap("n", "<leader>l", function()
    vim.lsp.buf.format({ async = true })
end)

vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "K", vim.lsp.buf.hover)
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)

vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
        ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
        ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
    },
    paste = {
        ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
        ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
    },
}
-- buffer delete without modify layout
keymap('n', '<leader>x', '<cmd>Bdelete<CR>', { desc = "Delete Buffer" })
