-- 最後の通常ウィンドウを閉じるときは補助ウィンドウも閉じる。
vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local current = vim.api.nvim_get_current_win()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if win ~= current and vim.bo[vim.api.nvim_win_get_buf(win)].buftype == "" then
        return
      end
    end
    vim.cmd.only({ bang = true })
  end,
})
