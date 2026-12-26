-- auto_save
vim.keymap.set("n", "<leader>as", "<Cmd>ASToggle<CR>", { desc = "Toggle AutoSave" })

-- dial
vim.keymap.set("n", "<C-a>", require("dial.map").inc_normal(), { desc = "Dial Increment" })
vim.keymap.set("n", "<C-d>", require("dial.map").dec_normal(), { desc = "Dial Decrement" })

-- translator
vim.keymap.set("v", "<leader>tr", "<Cmd>Translate W<CR>", { desc = "Translate selection" })

-- treesj
vim.keymap.set("n", "gS", "<Cmd>TSJToggle<CR>", { desc = "Toggle Split/Join" })

-- conform
vim.keymap.set("n", "==", function()
  require("conform").format({
    async = false,
    lsp_format = "fallback",
    stop_after_first = true,
  })
end, { desc = "Format buffer (language formatter)" })

-- submode
vim.keymap.set({ "n", "i" }, "<C-r>", function()
  require("config.run").run_for_ft()
end, { desc = "Run current file" })

vim.keymap.set({ "n", "i" }, "<C-m>", function()
  require("config.markdown").enable_markdown_mode()
end, { desc = "Enter Markdown Submode" })
