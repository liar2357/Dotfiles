vim.keymap.set("n", "<leader>hc", "<Cmd>ToggleHLChunk<CR>", { desc = "Toggle chunk highlighting" })
vim.keymap.set("n", "<leader>hi", "<Cmd>ToggleHLIndent<CR>", { desc = "Toggle indent guides" })
vim.keymap.set("n", "<leader>lr", function()
  require("lualine").refresh()
end, { desc = "Refresh lualine" })

-- メッセージ履歴を開く
vim.keymap.set("n", "<leader>nh", function()
  vim.cmd("Noice history")
end, { desc = "Show Noice history" })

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
end, { desc = "Toggle Noice" })
-- trouble
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Toggle diagnostics in Trouble" })

-- ufo
vim.keymap.set("n", "zR", require("ufo").openAllFolds, { desc = "Open All Folds" })
vim.keymap.set("n", "zM", require("ufo").closeAllFolds, { desc = "Close All Folds" })
