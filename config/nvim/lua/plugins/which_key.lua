return {
  "folke/which-key.nvim",
  version = "^3",
  event = "VeryLazy",
  opts = {
    delay = 300,
    triggers = { { "<auto>", mode = "nxo" } },
    -- 標準操作の英語の説明は混ぜず、自分で説明を付けたキーを案内する。
    filter = function(mapping)
      return mapping.group or require("config.keymap_search").has_description(mapping)
    end,
    plugins = { presets = false, marks = false, registers = false, spelling = false },
    show_help = false,
    icons = { mappings = false, keys = { Space = "Space" } },
    spec = {
      { "<leader>a", group = "自動保存" },
      { "<leader>b", group = "バッファ" },
      { "<leader>c", group = "コメント" },
      { "<leader>d", group = "差分と履歴" },
      { "<leader>f", group = "検索", mode = { "n", "x" } },
      { "<leader>g", group = "Git 操作" },
      { "<leader>h", group = "表示と変更箇所", mode = { "n", "x" } },
      { "<leader>l", group = "LazyGit とステータス行" },
      { "<leader>n", group = "新規ファイルと通知" },
      { "<leader>s", group = "シンボル" },
      { "<leader>w", group = "ウィンドウと診断" },
      { "<leader>x", group = "診断一覧" },
      { "<leader>t", group = "翻訳", mode = "x" },
    },
  },
}
