local sm = require("nvim-submode")
local md = require("config.markdown_utils")
local tb = require("config.md_table")

local function notify_desc(desc)
  if desc then
    vim.notify(desc, vim.log.levels.INFO, { title = "Markdown Mode" })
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
  notify_desc("Exit Markdown Mode")
  return "", sm.EXIT_SUBMODE
end

local markdown_mode = sm.build_submode({ name = "Markdown", timeoutlen = 200, is_count_enable = false }, {
  { "<Left>", "<Left>", { desc = "Move left" } },
  { "<Down>", "<Down>", { desc = "Move down" } },
  { "<Up>", "<Up>", { desc = "Move up" } },
  { "<Right>", "<Right>", { desc = "Move right" } },
  action("b", "Bold", md.bold),
  action("i", "Italic", md.italic),
  action("-", "Strikethrough", md.strikethrough),
  action("h", "horizontal Rule", md.horizontal_rule),
  action("#", "Comment (HTML)", md.comment),
  action("q", "Blockquote", md.quote),
  action("u", "Unordered List", md.unordered_list),
  action("o", "Ordered List", md.ordered_list),
  action("p", "Insert Image", md.insert_image),
  action("k", "Code Block", md.insert_codeblock),
  action("c", "Toggle Checkbox", md.toggle_checkbox),
  action("1", "H1", md.H1),
  action("2", "H2", md.H2),
  action("3", "H3", md.H3),
  action("l", "Insert Link", md.link_template),
  action("t", "Insert Table", tb.insert_table_dynamic),
  action("ar", "Add Row", tb.insert_row_below),
  action("dr", "Delete Row", tb.delete_row),
  action("ac", "Add Col", tb.insert_col_right),
  action("dc", "Delete Col", tb.delete_col),

  { "jk", exit, { desc = "Exit Markdown Mode" } },
  { "<Esc>", exit, { desc = "Exit Markdown Mode" } },
})
function markdown_mode.enable()
  notify_desc("Enter Markdown Mode")
  sm.enable(markdown_mode)
end

return {
  enable_markdown_mode = markdown_mode.enable,
}
