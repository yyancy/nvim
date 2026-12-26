---Paste cleanup utilities
---
---Strips stray ^M (\r) characters that show up when pasting text that
---originated with CRLF line endings (common on WSL2 when pasting from the
---Windows side). Provides:
---  - `clean_last_paste()`: clean the region just affected by a put/paste
---    (used by the `p`/`P`/`<C-v>` keymaps right after the paste happens)
---  - `strip_cr_range()` / the `:StripCR` user command: a manual fallback
---    that can clean a whole buffer or a visual/line range on demand
---
---@module paste_clean

local M = {}

---Remove \r characters from a list of lines (mutates and returns it).
---@param lines string[]
---@return string[]
function M.strip_cr_lines(lines)
  for i, line in ipairs(lines) do
    lines[i] = line:gsub("\r", "")
  end
  return lines
end

---Clean the region most recently affected by a put/paste, using the
---`[`/`]` marks that Neovim sets after `p`, `P`, `:put`, etc.
function M.clean_last_paste()
  local start_pos = vim.api.nvim_buf_get_mark(0, "[")
  local end_pos = vim.api.nvim_buf_get_mark(0, "]")
  local s, e = start_pos[1], end_pos[1]
  if s == 0 or e == 0 then
    return
  end
  if e < s then
    s, e = e, s
  end
  local lines = vim.api.nvim_buf_get_lines(0, s - 1, e, false)
  local changed = false
  for i, line in ipairs(lines) do
    if line:find("\r", 1, true) then
      lines[i] = line:gsub("\r", "")
      changed = true
    end
  end
  if changed then
    vim.api.nvim_buf_set_lines(0, s - 1, e, false, lines)
  end
end

---Strip \r from an explicit 1-indexed, inclusive line range (manual fallback).
---@param start_line integer
---@param end_line integer
function M.strip_cr_range(start_line, end_line)
  local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)
  vim.api.nvim_buf_set_lines(0, start_line - 1, end_line, false, M.strip_cr_lines(lines))
end

---Register the `:StripCR` user command and anything else needed at startup.
function M.setup()
  vim.api.nvim_create_user_command("StripCR", function(opts)
    if opts.range == 0 then
      M.strip_cr_range(1, vim.api.nvim_buf_line_count(0))
    else
      M.strip_cr_range(opts.line1, opts.line2)
    end
  end, {
    range = true,
    desc = "Strip ^M (CR) characters from the buffer, or from a given/visual range",
  })
end

return M
