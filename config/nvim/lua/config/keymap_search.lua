local M = {}
local key_width = 15
local api = vim.api

-- Neovim や外部プラグインが自動登録する英語の操作は候補から除く。
local japanese = vim.regex("[ぁ-んァ-ヶ一-龯]")
function M.has_description(mapping)
  return type(mapping.desc) == "string" and japanese:match_str(mapping.desc) ~= nil
end

local function mappings(mode)
  local active = {}
  -- 説明がないローカル定義も同じキーのグローバル定義を上書きする。
  for _, list in ipairs({ api.nvim_get_keymap(mode), api.nvim_buf_get_keymap(0, mode) }) do
    for _, map in ipairs(list) do
      active[map.lhs] = map
    end
  end

  local results = {}
  for _, map in pairs(active) do
    if M.has_description(map) and not map.lhs:match("^<Plug>") and not map.lhs:match("^<SNR>") then
      table.insert(results, map)
    end
  end
  table.sort(results, function(a, b)
    return a.lhs < b.lhs
  end)
  return results
end

function M.open()
  local actions = require("telescope.actions")
  local state = require("telescope.actions.state")
  local visual = vim.fn.mode() ~= "n"
  local mode = visual and "x" or "n"
  local win, buf = api.nvim_get_current_win(), api.nvim_get_current_buf()
  local results = mappings(mode)
  if visual then
    vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
  end

  require("telescope.pickers")
    .new({}, {
      prompt_title = "キー割り当て検索（" .. (visual and "選択" or "通常") .. "モード）",
      results_title = "Enter で実行 ・ Esc で閉じる",
      sorting_strategy = "ascending",
      layout_config = { prompt_position = "top" },
      finder = require("telescope.finders").new_table({
        results = results,
        entry_maker = function(map)
          local key = map.lhs:gsub("^ ", "Space ")
          return { value = map, ordinal = map.desc, display = string.format("%-" .. key_width .. "s %s", key, map.desc) }
        end,
      }),
      sorter = require("telescope.sorters").Sorter:new({
        scoring_function = function(_, prompt, desc)
          return desc:lower():find(prompt:lower(), 1, true) or -1
        end,
        highlighter = function(_, prompt, display)
          if prompt == "" then
            return {}
          end
          local first, last = display:lower():find(prompt:lower(), key_width + 1, true)
          if first then
            return { { start = first, finish = last } }
          end
        end,
      }),
      attach_mappings = function(prompt_buf, map)
        map("i", "<Esc>", actions.close)
        map("n", "<Esc>", actions.close)
        actions.select_default:replace(function()
          local entry = state.get_selected_entry()
          if not entry then
            return
          end
          actions.close(prompt_buf)
          -- 検索欄の挿入モードが終わってから元の画面にキーを渡す。
          vim.schedule(function()
            if api.nvim_get_current_win() ~= win or api.nvim_get_current_buf() ~= buf then
              vim.notify("元の画面が変わったため実行を中止しました", vim.log.levels.WARN)
              return
            end
            if visual then
              vim.cmd("normal! gv")
            end
            api.nvim_feedkeys(vim.keycode(entry.value.lhs), "mt", false)
          end)
        end)
        return true
      end,
    })
    :find()
end

return M
