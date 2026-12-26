-- バッファ切り替え
vim.keymap.set("n", "<C-l>", "<Cmd>BufferNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<C-h>", "<Cmd>BufferPrevious<CR>", { desc = "Previous buffer" })

-- 特定バッファにジャンプ（1〜9あたり）
for i = 1, 9 do
  vim.keymap.set("n", "<leader>b" .. i, string.format("<Cmd>BufferGoto %d<CR>", i), { desc = "Go to buffer " .. i })
end

-- 現在のバッファを閉じる
vim.keymap.set("n", "<leader>q", "<Cmd>BufferClose<CR>", { desc = "Close buffer" })
vim.keymap.set("n", "<leader>q!", "<Cmd>bd!<CR>", { desc = "Close buffer OVERRIDE" })

vim.keymap.set("n", "<leader>e", "<Cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
vim.keymap.set("n", "<leader>ef", "<Cmd>NvimTreeFocus<CR>", { desc = "Focus on file explorer" })

local select = require("nvim-treesitter-textobjects.select")
for key, query in pairs({ af = "@function.outer", ["if"] = "@function.inner" }) do
  vim.keymap.set({ "o", "x" }, key, function()
    select.select_textobject(query, "textobjects")
  end)
end
local move = require("nvim-treesitter-textobjects.move")
vim.keymap.set("n", "]f", function()
  move.goto_next_start("@function.outer", "textobjects")
end)
vim.keymap.set("n", "[f", function()
  move.goto_previous_start("@function.outer", "textobjects")
end)

-- accelerated-jk
vim.keymap.set("n", "j", "<Plug>(accelerated_jk_gj)", { silent = true })
vim.keymap.set("n", "k", "<Plug>(accelerated_jk_gk)", { silent = true })

-- dropbar
vim.keymap.set("n", "<leader>;", require("dropbar.api").pick, { desc = "Dropbar Pick" })

-- glance
vim.keymap.set("n", "gd", "<Cmd>Glance definitions<CR>", { desc = "Glance Definitions" })
vim.keymap.set("n", "gr", "<Cmd>Glance references<CR>", { desc = "Glance References" })

-- namu
vim.keymap.set("n", "<leader>sc", ":Namu symbols<cr>")
vim.keymap.set("n", "<leader>sw", ":Namu workspace<cr>")
vim.keymap.set("n", "<leader>wa", function()
  vim.diagnostic.open_float(nil, {
    focus = false,
    border = "rounded",
    source = "always",
  })
end)

-- telescope
vim.keymap.set("n", "<leader>ff", "<Cmd>Telescope find_files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<Cmd>Telescope live_grep<CR>", { desc = "Grep in project" })
vim.keymap.set("n", "<leader>fb", "<Cmd>Telescope buffers<CR>", { desc = "List buffers" })
