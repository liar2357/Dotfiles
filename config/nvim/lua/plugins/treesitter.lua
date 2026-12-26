return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",

  config = function()
    require("nvim-treesitter").install({
      "lua",
      "vim",
      "vimdoc",
      "query",
      "rust",
      "python",
      "javascript",
      "typescript",
      "html",
      "css",
      "json",
      "jsonc",
      "toml",
      "yaml",
      "xml",
      "bash",
      "markdown",
      "markdown_inline",
      "tsx",
    })

    -- 旧コマンド名からも標準の構文木ビューを開閉できるようにする。
    local inspector, tree_buffer
    vim.api.nvim_create_user_command("TSPlaygroundToggle", function()
      if inspector and vim.api.nvim_win_is_valid(inspector) and vim.api.nvim_win_get_buf(inspector) == tree_buffer then
        vim.api.nvim_win_close(inspector, false)
        inspector = nil
        return
      end
      local source = vim.api.nvim_get_current_win()
      vim.cmd.InspectTree()
      if source ~= vim.api.nvim_get_current_win() then
        inspector = vim.api.nvim_get_current_win()
        tree_buffer = vim.api.nvim_get_current_buf()
      end
    end, {})

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(event)
        local lang = vim.treesitter.language.get_lang(event.match)
        if lang and vim.treesitter.language.add(lang) then
          vim.treesitter.start(event.buf, lang)
        end
      end,
    })
  end,
}
