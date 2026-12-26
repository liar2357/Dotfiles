vim.keymap.set("n", "<leader>hc", "<Cmd>ToggleHLChunk<CR>", { desc = "ブロックの強調表示を切り替え" })
vim.keymap.set("n", "<leader>hi", "<Cmd>ToggleHLIndent<CR>", { desc = "インデントガイドを切り替え" })
vim.keymap.set("n", "<leader>lr", function()
  require("lualine").refresh()
end, { desc = "ステータス行を更新" })

-- メッセージ履歴を開く
vim.keymap.set("n", "<leader>nh", function()
  vim.cmd("Noice history")
end, { desc = "メッセージ履歴を表示" })

-- Noice のメッセージ表示にはコマンドライン UI が必要なため一緒に切り替える。
local enabled = true
vim.keymap.set("n", "<leader>ni", function()
  local noice = require("noice")
  if enabled then
    noice.disable()
  else
    noice.enable()
  end
  enabled = not enabled
end, { desc = "Noice の表示を切り替え" })
-- trouble
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "診断一覧を開閉" })

-- ufo
vim.keymap.set("n", "zR", require("ufo").openAllFolds, { desc = "折り畳みをすべて開く" })
vim.keymap.set("n", "zM", require("ufo").closeAllFolds, { desc = "折り畳みをすべて閉じる" })
