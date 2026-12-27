local sm = require("nvim-submode")
local md = require("config.markdown_utils")
local tb = require("config.md_table")

local function notify_desc(desc)
  if desc then
    vim.notify(desc, vim.log.levels.INFO, { title = "Markdown モード" })
  end
end

local function action(key, label, callback)
  return {
    key,
    function()
      notify_desc(label)
      callback()
    end,
    { desc = label },
  }
end

local function exit()
  notify_desc("Markdown モードを終了")
  return "", sm.EXIT_SUBMODE
end

local markdown_mode = sm.build_submode({ name = "Markdown", timeoutlen = 200, is_count_enable = false }, {
  { "<Left>", "<Left>", { desc = "左に移動" } },
  { "<Down>", "<Down>", { desc = "下に移動" } },
  { "<Up>", "<Up>", { desc = "上に移動" } },
  { "<Right>", "<Right>", { desc = "右に移動" } },
  action("b", "太字", md.bold),
  action("i", "斜体", md.italic),
  action("-", "取り消し線", md.strikethrough),
  action("h", "水平線", md.horizontal_rule),
  action("#", "HTML コメント", md.comment),
  action("q", "引用", md.quote),
  action("u", "箇条書き", md.unordered_list),
  action("o", "番号付きリスト", md.ordered_list),
  action("p", "画像を挿入", md.insert_image),
  action("k", "コードブロック", md.insert_codeblock),
  action("c", "チェックを切り替え", md.toggle_checkbox),
  action("1", "見出し 1", md.H1),
  action("2", "見出し 2", md.H2),
  action("3", "見出し 3", md.H3),
  action("l", "リンクを挿入", md.link_template),
  action("t", "表を挿入", tb.insert_table_dynamic),
  action("ar", "行を追加", tb.insert_row_below),
  action("dr", "行を削除", tb.delete_row),
  action("ac", "列を追加", tb.insert_col_right),
  action("dc", "列を削除", tb.delete_col),

  { "jk", exit, { desc = "Markdown モードを終了" } },
  { "<Esc>", exit, { desc = "Markdown モードを終了" } },
})
function markdown_mode.enable()
  notify_desc("Markdown モードを開始")
  sm.enable(markdown_mode)
end

return {
  enable_markdown_mode = markdown_mode.enable,
}
