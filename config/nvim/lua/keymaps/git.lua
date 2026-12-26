-- Diffview を開く／閉じる
vim.keymap.set("n", "<leader>dd", "<Cmd>DiffviewOpen<CR>", { desc = "Git 差分を開く" })
vim.keymap.set("n", "<leader>dc", "<Cmd>DiffviewClose<CR>", { desc = "Git 差分を閉じる" })

-- ファイル履歴を表示（カレントファイル）
vim.keymap.set(
  "n",
  "<leader>dh",
  "<Cmd>DiffviewFileHistory %<CR>",
  { desc = "現在のファイルの変更履歴を表示" }
)

-- ナビゲーション
vim.keymap.set("n", "]g", "<Cmd>Gitsigns nav_hunk next<CR>", { desc = "次の変更箇所に移動" })
vim.keymap.set("n", "[g", "<Cmd>Gitsigns nav_hunk prev<CR>", { desc = "前の変更箇所に移動" })

-- プレビューと blame
vim.keymap.set("n", "<leader>gp", "<Cmd>Gitsigns preview_hunk<CR>", { desc = "変更箇所をプレビュー" })
vim.keymap.set("n", "<leader>gb", "<Cmd>Gitsigns blame_line<CR>", { desc = "現在行の変更者を表示" })

-- ステージ、リセット、アンステージ
vim.keymap.set("n", "<leader>gs", "<Cmd>Gitsigns stage_hunk<CR>", { desc = "変更箇所をステージ" })
vim.keymap.set("n", "<leader>gr", "<Cmd>Gitsigns reset_hunk<CR>", { desc = "変更箇所を破棄" })
vim.keymap.set(
  "n",
  "<leader>gu",
  "<Cmd>Gitsigns undo_stage_hunk<CR>",
  { desc = "直前のステージを取り消す" }
)

-- バッファ全体
vim.keymap.set("n", "<leader>gS", "<Cmd>Gitsigns stage_buffer<CR>", { desc = "ファイル全体をステージ" })
vim.keymap.set(
  "n",
  "<leader>gR",
  "<Cmd>Gitsigns reset_buffer<CR>",
  { desc = "ファイル全体の未ステージの変更を破棄" }
)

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
end, { desc = "LazyGit を開閉" })
