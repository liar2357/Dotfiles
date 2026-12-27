vim.opt.termguicolors = true

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.helplang = "ja,en"

vim.wo.number = true

-- Clipboard provider auto detection
local is_wayland = os.getenv("WAYLAND_DISPLAY") ~= nil
local is_x11 = os.getenv("DISPLAY") ~= nil
local is_ssh = os.getenv("SSH_TTY") ~= nil

if is_ssh then
  -- ssh セッションでは OSC52 を優先
  vim.g.clipboard = "osc52"
elseif is_wayland then
  vim.g.clipboard = {
    name = "wl-clipboard",
    copy = {
      ["+"] = "wl-copy --type text/plain",
      ["*"] = "wl-copy --primary --type text/plain",
    },
    paste = {
      ["+"] = "wl-paste --no-newline",
      ["*"] = "wl-paste --no-newline --primary",
    },
    cache_enabled = 0,
  }
elseif is_x11 then
  vim.g.clipboard = {
    name = "xclip",
    copy = {
      ["+"] = "xclip -selection clipboard -in",
      ["*"] = "xclip -selection primary -in",
    },
    paste = {
      ["+"] = "xclip -selection clipboard -out",
      ["*"] = "xclip -selection primary -out",
    },
    cache_enabled = 0,
  }
end

if vim.g.vscode ~= nil then
  return
end
if vim.fn.has("win32") == 1 then
  vim.opt.shell = "pwsh"

  vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"

  vim.opt.shellredir = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"

  vim.opt.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"

  vim.opt.shellquote = ""
  vim.opt.shellxquote = ""
else
  vim.o.shell = "zsh"
end
