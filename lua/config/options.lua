-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Init custom plugin
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    require("util.inputmethod").setup()
    require("util.yank").setup()
    require("util.paste_clean").setup()
  end,
})

-- Strip stray ^M (\r) characters from terminal bracketed-paste input (mouse
-- paste, terminal/tmux/zellij paste shortcuts, etc.) before Neovim's default
-- paste handler inserts it. This catches CRLF text pasted from Windows/WSL
-- sources without needing a register-based workaround.
do
  local default_paste = vim.paste
  ---@diagnostic disable-next-line: duplicate-set-field
  vim.paste = function(lines, phase)
    for i, line in ipairs(lines) do
      lines[i] = line:gsub("\r", "")
    end
    return default_paste(lines, phase)
  end
end

-- Customize LSP float window max width for better diagnostics display
-- (vim.lsp.with was removed in Neovim 0.11, so wrap open_floating_preview instead)
local orig_open_floating_preview = vim.lsp.util.open_floating_preview
---@diagnostic disable-next-line: duplicate-set-field
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
  opts = vim.tbl_deep_extend("force", { border = "single", max_width = 50 }, opts or {})
  return orig_open_floating_preview(contents, syntax, opts, ...)
end

-- Clipboard integration
vim.opt.clipboard = "unnamedplus"

-- Disable Python style recommendations from python.vim
vim.g.python_recommended_style = 0

-- Timeout for key sequences
vim.opt.timeoutlen = 1000

-- Indentation
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2

-- Line wrapping
vim.opt.textwidth = 80
vim.opt.colorcolumn = "80"

-- Fix background color in Zellij terminal
vim.schedule(function()
  -- vim.o.background = "dark"
end)
