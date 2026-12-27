-- Move between nvim windows; at the edge, hand over to the surrounding herdr/tmux pane.
-- vim-tmux-navigator only knows about tmux, so herdr is handled here.
local function navigate(wincmd, direction, tmux_cmd)
  return function()
    if vim.env.TMUX or not vim.env.HERDR_PANE_ID then
      vim.cmd(tmux_cmd)
      return
    end
    local win = vim.api.nvim_get_current_win()
    vim.cmd.wincmd(wincmd)
    if win == vim.api.nvim_get_current_win() then
      -- go through the script so herdr remembers which pane to return to
      local script = vim.fn.expand("~/.config/herdr/navigate.sh")
      vim.system({ "bash", script, direction }, { env = { HERDR_ACTIVE_PANE_ID = vim.env.HERDR_PANE_ID } })
    end
  end
end

return {
  {
    "tpope/vim-abolish",
    vscode = true,
    init = function()
      -- Disable coercion mappings. I use coerce.nvim for that.
      vim.g.abolish_no_mappings = true
    end,
    config = function()
      vim.g.abolish_save_file = vim.fn.stdpath("config") .. "/after/plugin/abolish.vim"
    end,
  },
  {
    "gregorias/coerce.nvim",
    vscode = true,
    tag = "v5.0.0",
    config = true,
    dependencies = {
      { "gregorias/coop.nvim", vscode = true },
    },
  },
  {
    "christoomey/vim-tmux-navigator",
    keys = {
      { "<c-h>", navigate("h", "left", "TmuxNavigateLeft"), mode = "n" },
      { "<c-j>", navigate("j", "down", "TmuxNavigateDown"), mode = "n" },
      { "<c-k>", navigate("k", "up", "TmuxNavigateUp"), mode = "n" },
      { "<c-l>", navigate("l", "right", "TmuxNavigateRight"), mode = "n" },
    },
    -- must be set before the plugin loads, or its default maps override the ones above
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
  },
  {
    -- add iv/av text object for variable name
    "Julian/vim-textobj-variable-segment",
    event = "VeryLazy",
    vscode = true,
    dependencies = {
      { "kana/vim-textobj-user", vscode = true },
    },
  },
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "super-tab",
        ["<CR>"] = {
          "select_and_accept",
          "fallback",
        },
      },
      completion = {
        list = {
          selection = {
            preselect = true,
            auto_insert = false,
          },
        },
      },
    },
  },
  {
    "gbprod/yanky.nvim",
    enabled = false,
    vscode = true,
    -- yanky.nvim provides yank history and better paste behavior
    -- Disabled in favor of custom lua/util/yank.lua implementation
    -- which focuses on cursor position preservation during yank operations
  },
  {
    "kkharji/sqlite.lua",
    vscode = true,
    lazy = false,
    -- sqlite.lua: SQLite wrapper for Lua
    -- Dependency for other plugins (e.g., window management, caching)
    -- Required even if not directly used, provides database functionality to plugins
  },
  {
    "mg979/vim-visual-multi",
    vscode = true,
    lazy = false,
    keys = {
      { "<C-LeftMouse>", "<Plug>(VM-Mouse-Cursor)", mode = { "n" } },
      { "<C-RightMouse>", "<Plug>(VM-Mouse-Word)", mode = { "n" } },
    },
    config = function()
      vim.g.VM_theme = "ocean"
      vim.g.VM_mouse_mappings = 1
      vim.g.VM_user_operators = { "ciq" }
    end,
  },
}
