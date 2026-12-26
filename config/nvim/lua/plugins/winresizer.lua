return {
  "simeji/winresizer",
  keys = { { "<Leader>wr", "<Cmd>WinResizerStartResize<CR>", desc = "ウィンドウのサイズを変更" } },
  config = function()
    vim.g.winresizer_start_key = "<Leader>wr"
  end,
}
