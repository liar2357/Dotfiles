require("config.options")
require("keymaps.main")

if vim.g.vscode ~= nil then
  return
end

require("config.autocmds")
require("config.filetypes")
require("config.lazy")
require("color.ts_highlight_vsc").setup()

require("keymaps.editing")
require("keymaps.navigation")
require("keymaps.git")
require("keymaps.ui")
