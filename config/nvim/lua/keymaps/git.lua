-- Diffview を開く／閉じる
vim.keymap.set("n", "<leader>dd", "<Cmd>DiffviewOpen<CR>", { desc = "Open diff view" })
vim.keymap.set("n", "<leader>dc", "<Cmd>DiffviewClose<CR>", { desc = "Close diff view" })

-- ファイル履歴を表示（カレントファイル）
vim.keymap.set("n", "<leader>dh", "<Cmd>DiffviewFileHistory %<CR>", { desc = "Diffview file history" })

-- ナビゲーション
vim.keymap.set("n", "]g", "<Cmd>Gitsigns nav_hunk next<CR>", { desc = "Next Git hunk" })
vim.keymap.set("n", "[g", "<Cmd>Gitsigns nav_hunk prev<CR>", { desc = "Prev Git hunk" })

-- プレビューと blame
vim.keymap.set("n", "<leader>gp", "<Cmd>Gitsigns preview_hunk<CR>", { desc = "Preview Git hunk" })
vim.keymap.set("n", "<leader>gb", "<Cmd>Gitsigns blame_line<CR>", { desc = "Blame current line" })

-- ステージ、リセット、アンステージ
vim.keymap.set("n", "<leader>gs", "<Cmd>Gitsigns stage_hunk<CR>", { desc = "Stage hunk" })
vim.keymap.set("n", "<leader>gr", "<Cmd>Gitsigns reset_hunk<CR>", { desc = "Reset hunk" })
vim.keymap.set("n", "<leader>gu", "<Cmd>Gitsigns undo_stage_hunk<CR>", { desc = "Undo stage hunk" })

-- バッファ全体
vim.keymap.set("n", "<leader>gS", "<Cmd>Gitsigns stage_buffer<CR>", { desc = "Stage buffer" })
vim.keymap.set("n", "<leader>gR", "<Cmd>Gitsigns reset_buffer<CR>", { desc = "Reset buffer" })

-- toggleterm 経由で lazygit をフロート起動
local Terminal = require("toggleterm.terminal").Terminal
local lazygit_term = Terminal:new({
  cmd = "lazygit",
  direction = "float",
  hidden = true,
  on_open = function()
    vim.cmd("startinsert!")
  end,
})

vim.keymap.set({ "n", "t" }, "<leader>lg", function()
  lazygit_term:toggle()
end, { desc = "Toggle Lazygit via toggleterm" })
