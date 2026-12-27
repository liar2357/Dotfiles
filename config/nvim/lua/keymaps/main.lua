local map = vim.keymap.set
map("n", "<C-s>", ":w<CR>", { desc = "ファイルを保存" })
map("n", "<C-v>", '"+p', { desc = "クリップボードから貼り付け" })
map("n", "p", "]p", { desc = "インデントを合わせて貼り付け" })

map({ "n", "v" }, "H", "0", { desc = "行頭に移動" })
map({ "n", "v" }, "J", "10j", { desc = "10 行下に移動" })
map({ "n", "v" }, "K", "10k", { desc = "10 行上に移動" })
map({ "n", "v" }, "L", "$", { desc = "行末に移動" })

map("n", "<CR>", "o<Esc>", { desc = "下に空行を追加" })
map("n", "<S-CR>", "<S-o><Esc>", { desc = "上に空行を追加" })
map("n", "<BS>", "i<BS><Esc>", { desc = "直前の文字を削除" })
map("n", "U", "<C-r>", { desc = "やり直す" })

map("i", "jk", "<Esc>", { desc = "挿入モードを終了" })

map("v", "v", "<C-v>", { desc = "矩形選択に切り替え" })
map("v", "<C-c>", '"+y', { desc = "選択範囲をコピー" })
map("v", "<C-x>", '"+d', { desc = "選択範囲を切り取り" })
map("v", ",", "<Esc>ggVG", { desc = "全体を選択" })
map("v", "jk", "<Esc>", { desc = "選択を解除" })

map("n", "<leader>nf", function()
  vim.cmd("enew") -- 空の新規バッファ
  vim.cmd("startinsert") -- すぐ入力モード
end, { desc = "新規ファイルを作成" })

map("n", "<C-w>v", ":vs<CR>", { desc = "ウィンドウを左右に分割" })
map("n", "<C-w>h", ":sp<CR>", { desc = "ウィンドウを上下に分割" })
-- 通常版では Dial と Conform が担当する。
if vim.g.vscode ~= nil then
  map("n", "<C-d>", "<C-x>", { desc = "数値を減らす" })
  map("n", "==", "gg=G''", { desc = "ファイル全体のインデントを整える" })
end
