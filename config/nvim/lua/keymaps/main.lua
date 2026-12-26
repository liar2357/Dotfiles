local map = vim.keymap.set
map("n", "<C-s>", ":w<CR>")
map("n", "<C-v>", '"+p')
map("n", "p", "]p")

map({ "n", "v" }, "H", "0")
map({ "n", "v" }, "J", "10j")
map({ "n", "v" }, "K", "10k")
map({ "n", "v" }, "L", "$")

map("n", "<CR>", "o<Esc>")
map("n", "<S-CR>", "<S-o><Esc>")
map("n", "<BS>", "i<BS><Esc>")
map("n", "U", "<C-r>")

map("i", "jk", "<Esc>")

map("v", "v", "<C-v>")
map("v", "<C-c>", '"+y')
map("v", "<C-x>", '"+d')
map("v", ",", "<Esc>ggVG")
map("v", "jk", "<Esc>")

map("n", "<leader>nf", function()
  vim.cmd("enew") -- 空の新規バッファ
  vim.cmd("startinsert") -- すぐ入力モード
end, { desc = "New file (buffer)" })

map("n", "<C-w>v", ":vs<CR>")
map("n", "<C-w>h", ":sp<CR>")
-- 通常版では Dial と Conform が担当する。
if vim.g.vscode ~= nil then
  map("n", "<C-d>", "<C-x>")
  map("n", "==", "gg=G''")
end
