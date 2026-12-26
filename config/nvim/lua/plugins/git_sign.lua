return {
  "lewis6991/gitsigns.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = { "BufReadPre", "BufNewFile" }, -- Git 差分のサインをバッファ読み込み時に有効化
  config = function()
    require("gitsigns").setup({
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked = { text = "┆" },
      },
      -- Git blame の設定
      current_line_blame = true, -- 現在の行の blame 情報を仮想テキストで表示
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol", -- 行末 (end-of-line) に表示
        delay = 500, -- 遅延 (ミリ秒)
        ignore_whitespace = false,
      },
      -- word diff (単語レベル差分) を有効にするか
      word_diff = false,

      -- hunk を監視する Git ディレクトリ設定
      watch_gitdir = {
        interval = 1000,
        follow_files = true,
      },

      -- サインの優先度 (他の sign と重なったときの優先順位)
      sign_priority = 6,

      -- 大きいファイルでは gitsigns を無効化 (パフォーマンス対策)
      max_file_length = 40000, -- 行数の上限 (この例では 40000 行)

      -- プレビュー設定 (hunk プレビューウィンドウ)
      preview_config = {
        style = "minimal",
        relative = "cursor",
        row = 0,
        col = 1,
        border = "single",
      },

      -- 各種アクション用の on_attach コールバック (キーマップ設定など)
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        -- ナビゲーション
        map("n", "]c", function()
          if vim.wo.diff then
            vim.cmd("normal ]c")
          else
            gs.nav_hunk("next")
          end
        end, { desc = "次の変更箇所に移動" })

        map("n", "[c", function()
          if vim.wo.diff then
            vim.cmd("normal [c")
          else
            gs.nav_hunk("prev")
          end
        end, { desc = "前の変更箇所に移動" })

        -- ステージ / リセット
        map("n", "<leader>hs", gs.stage_hunk, { desc = "変更箇所をステージ" })
        map("n", "<leader>hr", gs.reset_hunk, { desc = "変更箇所を破棄" })
        map("v", "<leader>hs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, { desc = "選択範囲をステージ" })
        map("v", "<leader>hr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, { desc = "選択範囲の変更を破棄" })

        -- プレビュー
        map("n", "<leader>hp", gs.preview_hunk, { desc = "変更箇所をプレビュー" })

        -- Blame トグル
        map("n", "<leader>hb", gs.toggle_current_line_blame, { desc = "現在行の変更者表示を切り替え" })

        -- 差分を Quickfix リスト or Loclist に出す
        map("n", "<leader>hq", gs.setqflist, { desc = "変更箇所をクイックフィックス一覧に登録" })
        map("n", "<leader>hl", gs.setloclist, { desc = "変更箇所をロケーションリストに登録" })

        -- テキストオブジェクト (hunk) 選択
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "変更箇所を選択" })
      end,
    })
  end,
}
