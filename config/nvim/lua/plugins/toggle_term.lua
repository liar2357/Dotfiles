return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      persist_size = true,
      direction = "horizontal",
      close_on_exit = false,
      shell = vim.o.shell,
      float_opts = {
        border = "double",
        width = 80,
        height = 20,
        winblend = 3,
        highlights = {
          border = "Normal",
          background = "Normal",
        },
      },

      on_open = function(term)
        vim.cmd("startinsert!")

        vim.keymap.set("n", "q", "<Cmd>close<CR>", { buffer = term.bufnr, silent = true, desc = "端末を閉じる" })
      end,
    })
    -- 挿入中の Space を待ち受けず、通常モードでは端末番号も受け取る。
    vim.keymap.set(
      "n",
      "<leader>t",
      '<Cmd>execute v:count . "ToggleTerm"<CR>',
      { silent = true, desc = "端末を開閉" }
    )
    local codex
    local function toggle_codex()
      if not codex or not codex.bufnr or not vim.api.nvim_buf_is_valid(codex.bufnr) then
        if vim.fn.executable("codex") == 0 then
          vim.notify("Codex CLI が見つかりません。PATH を確認してください。", vim.log.levels.ERROR)
          return
        end
        codex = require("toggleterm.terminal").Terminal:new({
          cmd = "codex",
          dir = vim.fn.getcwd(),
          direction = "float",
          hidden = true,
          close_on_exit = true,
          float_opts = {
            width = function() return math.floor(vim.o.columns * 0.9) end,
            height = function() return math.floor(vim.o.lines * 0.85) end,
          },
          on_create = function(term)
            vim.keymap.set("t", "<F12>", toggle_codex, { buffer = term.bufnr, desc = "Codex を非表示" })
          end,
        })
      end
      codex:toggle()
    end
    vim.api.nvim_create_user_command("Codex", toggle_codex, { desc = "Codex を開閉" })
    vim.keymap.set("n", "<F12>", toggle_codex, { desc = "Codex を開閉" })

    vim.api.nvim_create_autocmd("TermOpen", {
      pattern = "term://*toggleterm#*",
      callback = function(event)
        -- Codex には Esc やチャット本文中の jk、Space をそのまま渡す。
        if codex and event.buf == codex.bufnr then
          return
        end
        local function opts(desc)
          return { buffer = event.buf, silent = true, desc = desc }
        end
        vim.keymap.set("t", "<leader>t", "<Cmd>ToggleTerm<CR>", opts("端末を開閉"))
        vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts("端末入力を終了"))
        vim.keymap.set("t", "jk", [[<C-\><C-n>]], opts("端末入力を終了"))
        vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts("左のウィンドウに移動"))
        vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts("下のウィンドウに移動"))
        vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts("上のウィンドウに移動"))
        vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts("右のウィンドウに移動"))
      end,
    })
  end,
}
