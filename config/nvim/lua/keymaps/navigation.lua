-- バッファ切り替え
vim.keymap.set("n", "<C-l>", "<Cmd>BufferNext<CR>", { desc = "次のバッファに移動" })
vim.keymap.set("n", "<C-h>", "<Cmd>BufferPrevious<CR>", { desc = "前のバッファに移動" })

-- 特定バッファにジャンプ（1〜9あたり）
for i = 1, 9 do
  vim.keymap.set(
    "n",
    "<leader>b" .. i,
    string.format("<Cmd>BufferGoto %d<CR>", i),
    { desc = "バッファに移動 " .. i }
  )
end

-- 現在のバッファを閉じる
vim.keymap.set("n", "<leader>q", "<Cmd>BufferClose<CR>", { desc = "バッファを閉じる" })
vim.keymap.set("n", "<leader>q!", "<Cmd>bd!<CR>", { desc = "変更を破棄してバッファを強制終了" })

vim.keymap.set("n", "<leader>e", "<Cmd>NvimTreeToggle<CR>", { desc = "ファイルツリーを開閉" })
vim.keymap.set("n", "<leader>ef", "<Cmd>NvimTreeFocus<CR>", { desc = "ファイルツリーに移動" })

local select = require("nvim-treesitter-textobjects.select")
for key, query in pairs({ af = "@function.outer", ["if"] = "@function.inner" }) do
  vim.keymap.set({ "o", "x" }, key, function()
    select.select_textobject(query, "textobjects")
  end, { desc = key == "af" and "関数全体を選択" or "関数の内部を選択" })
end
local move = require("nvim-treesitter-textobjects.move")
vim.keymap.set("n", "]f", function()
  move.goto_next_start("@function.outer", "textobjects")
end, { desc = "次の関数に移動" })
vim.keymap.set("n", "[f", function()
  move.goto_previous_start("@function.outer", "textobjects")
end, { desc = "前の関数に移動" })

-- accelerated-jk
vim.keymap.set("n", "j", "<Plug>(accelerated_jk_gj)", { silent = true, desc = "下に加速移動" })
vim.keymap.set("n", "k", "<Plug>(accelerated_jk_gk)", { silent = true, desc = "上に加速移動" })

-- dropbar
vim.keymap.set(
  "n",
  "<leader>;",
  require("dropbar.api").pick,
  { desc = "パンくずリストから移動先を選択" }
)

-- glance
vim.keymap.set("n", "gd", "<Cmd>Glance definitions<CR>", { desc = "定義をプレビュー" })
vim.keymap.set("n", "gr", "<Cmd>Glance references<CR>", { desc = "参照をプレビュー" })

-- namu
vim.keymap.set("n", "<leader>sc", ":Namu symbols<cr>", { desc = "ファイル内のシンボルを検索" })
vim.keymap.set("n", "<leader>sw", ":Namu workspace<cr>", { desc = "ワークスペースのシンボルを検索" })
vim.keymap.set("n", "<leader>wa", function()
  vim.diagnostic.open_float(nil, {
    focus = false,
    border = "rounded",
    source = "always",
  })
end, { desc = "カーソル位置の診断を表示" })

-- telescope
vim.keymap.set("n", "<leader>ff", "<Cmd>Telescope find_files<CR>", { desc = "ファイルを検索" })
vim.keymap.set(
  "n",
  "<leader>fg",
  "<Cmd>Telescope live_grep<CR>",
  { desc = "プロジェクト内の文字列を検索" }
)
vim.keymap.set("n", "<leader>fb", "<Cmd>Telescope buffers<CR>", { desc = "バッファを検索" })

vim.keymap.set({ "n", "x" }, "<leader>fk", function()
  require("config.keymap_search").open()
end, { desc = "キー割り当てを検索" })
