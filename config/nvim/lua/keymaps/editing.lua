-- auto_save
vim.keymap.set("n", "<leader>as", "<Cmd>ASToggle<CR>", { desc = "自動保存を切り替え" })

-- dial
vim.keymap.set("n", "<C-a>", require("dial.map").inc_normal(), { desc = "数値や日付を増やす" })
vim.keymap.set("n", "<C-d>", require("dial.map").dec_normal(), { desc = "数値や日付を減らす" })

-- translator
vim.keymap.set("v", "<leader>tr", "<Cmd>Translate W<CR>", { desc = "選択範囲を翻訳" })

-- treesj
vim.keymap.set("n", "gS", "<Cmd>TSJToggle<CR>", { desc = "コードの分割と結合を切り替え" })

-- conform
vim.keymap.set("n", "==", function()
  require("conform").format({
    async = false,
    lsp_format = "fallback",
    stop_after_first = true,
  })
end, { desc = "ファイル全体を整形" })

-- submode
vim.keymap.set({ "n", "i" }, "<C-r>", function()
  require("config.run").run_for_ft()
end, { desc = "現在のファイルを実行" })

vim.keymap.set({ "n", "i" }, "<C-m>", function()
  require("config.markdown").enable_markdown_mode()
end, { desc = "Markdown モードに入る" })
