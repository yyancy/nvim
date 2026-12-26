return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        matcher = {
          fuzzy = true,
        },
        sources = {
          -- 文件浏览器:左侧边栏,而不是浮窗
          explorer = {
            layout = {
              preview = false,
              layout = {
                backdrop = false,
                width = 40,
                min_width = 40,
                height = 0,
                position = "left",
                border = "none",
                box = "vertical",
                {
                  win = "input",
                  height = 1,
                  border = true,
                  title = "{title} {live} {flags}",
                  title_pos = "center",
                },
                { win = "list", border = "none" },
              },
            },
          },
        },
        -- 上下布局：列表在上，预览在下
        layout = {
          layout = {
            box = "vertical",
            width = 0.9,
            height = 0.85,
            border = "rounded",
            {
              box = "vertical",
              { win = "input", height = 1, border = "bottom" },
              { win = "list", border = "none" },
            },
            { win = "preview", height = 0.4, border = "top" },
          },
        },
        -- Java 等项目长路径缩短显示（保留最后 3 段）
        formatters = {
          file = {
            filename_first = true,
            truncate = 60,
          },
        },
      },
    },
    keys = {
      {
        "<leader>r",
        function()
          Snacks.picker.resume()
        end,
        desc = "Resume",
      },
      {
        "<leader>bb",
        function()
          Snacks.picker.buffers()
        end,
        desc = "Buffers",
      },
      {
        "<leader><space>",
        function()
          Snacks.picker.buffers()
        end,
        desc = "Buffers",
      },
      -- { "<leader>fa", LazyVim.pick("live_grep"), desc = "Grep (Root Dir)" },
    },
  },

  -- {
  --   "nvim-telescope/telescope.nvim",
  --   dependencies = {
  --     "nvim-telescope/telescope-file-browser.nvim",
  --     "nvim-telescope/telescope-fzf-native.nvim",
  --     "benfowler/telescope-luasnip.nvim",
  --   },
  --   keys = {
  --     {
  --       "<leader>fP",
  --       function()
  --         require("telescope.builtin").find_files({
  --           cwd = require("lazy.core.config").options.root,
  --         })
  --       end,
  --       desc = "Find Plugin File",
  --     },
  --     {
  --       "<leader>fl",
  --       function()
  --         local files = {} ---@type table<string, string>
  --         for _, plugin in pairs(require("lazy.core.config").plugins) do
  --           repeat
  --             if plugin._.module then
  --               local info = vim.loader.find(plugin._.module)[1]
  --               if info then
  --                 files[info.modpath] = info.modpath
  --               end
  --             end
  --             plugin = plugin._.super
  --           until not plugin
  --         end
  --         require("telescope.builtin").live_grep({
  --           default_text = "/",
  --           search_dirs = vim.tbl_values(files),
  --         })
  --       end,
  --       desc = "Find Lazy Plugin Spec",
  --     },
  --     {
  --       ";f",
  --       function()
  --         local builtin = require("telescope.builtin")
  --         builtin.find_files({
  --           no_ignore = true,
  --           hidden = true,
  --         })
  --       end,
  --       desc = "Lists files in your current working directory, respects .gitignore",
  --     },
  --     {
  --       "<leader>fa",
  --       function()
  --         local builtin = require("telescope.builtin")
  --         builtin.live_grep({
  --           additional_args = {
  --             "--no-ignore",
  --             "--hidden",
  --           },
  --         })
  --       end,
  --       desc = "Search for a string in your current working directory and get results live as you type, respects .gitignore",
  --     },
  --     {
  --       ";t",
  --       function()
  --         local builtin = require("telescope.builtin")
  --         builtin.help_tags()
  --       end,
  --       desc = "Lists available help tags and opens a new window with the relevant help info on <cr>",
  --     },
  --     {
  --       ";;",
  --       function()
  --         local builtin = require("telescope.builtin")
  --         builtin.resume()
  --       end,
  --       desc = "Resume the previous telescope picker",
  --     },
  --     {
  --       ";e",
  --       function()
  --         local builtin = require("telescope.builtin")
  --         builtin.diagnostics()
  --       end,
  --       desc = "Lists Diagnostics for all open buffers or a specific buffer",
  --     },
  --     {
  --       ";s",
  --       function()
  --         local builtin = require("telescope.builtin")
  --         builtin.treesitter()
  --       end,
  --       desc = "Lists Function names, variables, from Treesitter",
  --     },
  --     {
  --       ";st",
  --       function()
  --         require("telescope").extensions.luasnip.luasnip({})
  --       end,
  --       desc = "list lua snippets",
  --     },
  --     {
  --       ";sf",
  --       function()
  --         local telescope = require("telescope")
  --
  --         local function telescope_buffer_dir()
  --           return vim.fn.expand("%:p:h")
  --         end
  --
  --         telescope.extensions.file_browser.file_browser({
  --           path = "%:p:h",
  --           cwd = telescope_buffer_dir(),
  --           respect_gitignore = false,
  --           hidden = true,
  --           grouped = true,
  --           previewer = false,
  --           initial_mode = "normal",
  --           layout_config = { height = 40 },
  --         })
  --       end,
  --       desc = "Open File Browser with the path of the current buffer",
  --     },
  --   },
  --   config = function(_, opts)
  --     local telescope = require("telescope")
  --     local actions = require("telescope.actions")
  --     local fb_actions = require("telescope").extensions.file_browser.actions
  --
  --     opts = opts or {}
  --     opts.defaults = opts.defaults or {}
  --
  --     opts.defaults = vim.tbl_deep_extend("force", opts.defaults, {
  --       wrap_results = true,
  --       layout_strategy = "horizontal",
  --       layout_config = { prompt_position = "top" },
  --       sorting_strategy = "ascending",
  --       winblend = 0,
  --       mappings = {
  --         n = {
  --           ["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
  --         },
  --         i = {
  --           ["<esc>"] = actions.close,
  --         },
  --       },
  --     })
  --     opts.pickers = {
  --       diagnostics = {
  --         theme = "ivy",
  --         initial_mode = "normal",
  --         layout_config = {
  --           preview_cutoff = 9999,
  --         },
  --       },
  --     }
  --     opts.extensions = {
  --       file_browser = {
  --         theme = "dropdown",
  --         -- disables netrw and use telescope-file-browser in its place
  --         hijack_netrw = true,
  --         mappings = {
  --           -- your custom insert mode mappings
  --           ["n"] = {
  --             -- your custom normal mode mappings
  --             ["N"] = fb_actions.create,
  --             ["h"] = fb_actions.goto_parent_dir,
  --             ["/"] = function()
  --               vim.cmd("startinsert")
  --             end,
  --             ["<C-u>"] = function(prompt_bufnr)
  --               for i = 1, 10 do
  --                 actions.move_selection_previous(prompt_bufnr)
  --               end
  --             end,
  --             ["<C-d>"] = function(prompt_bufnr)
  --               for i = 1, 10 do
  --                 actions.move_selection_next(prompt_bufnr)
  --               end
  --             end,
  --             ["<PageUp>"] = actions.preview_scrolling_up,
  --             ["<PageDown>"] = actions.preview_scrolling_down,
  --           },
  --         },
  --       },
  --     }
  --     telescope.setup(opts)
  --     require("telescope").load_extension("fzf")
  --     require("telescope").load_extension("file_browser")
  --     require("telescope").load_extension("luasnip")
  --   end,
  -- },
  {
    "folke/flash.nvim",
    enabled = true,
    opts = {
      label = {
        exclude = "yt",
      },
      modes = {
        search = {
          enabled = false,
        },
        char = {
          enabled = false,
          jump_labels = true,
          multi_line = false,
          label = {
            exclude = "yt",
          },
        },
      },
    },
    keys = {
      -- { "s", mode = { "n", "x", "o" }, false },
      -- { "S", mode = { "n", "x", "o" }, false },
      { "r", mode = "o", false },
      { "R", mode = { "o", "x" }, false },
      -- {
      --   "<A-s>",
      --   mode = { "n", "x", "o" },
      --   function()
      --     require("flash").jump()
      --   end,
      --   desc = "Flash",
      -- },
      {
        "<A-s>",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump({ continue = true })
        end,
        desc = "repeat last jump search",
      },
      {
        "<leader><A-s>",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash",
      },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 1000, virtual_text_pos = "eol" },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      incremental_selection = {
        keymaps = {
          node_incremental = "v",
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    opts = {
      max_lines = 5,
      mode = "cursor",
    },
  },
  {
    "chrisgrieser/nvim-spider",
    enabled = false,
    lazy = true,
    keys = {
      { "w", "<cmd>lua require('spider').motion('w')<CR>", mode = { "n", "o", "x" } },
      { "e", "<cmd>lua require('spider').motion('e')<CR>", mode = { "n", "o", "x" } },
      { "b", "<cmd>lua require('spider').motion('b')<CR>", mode = { "n", "o", "x" } },
      { "ge", "<cmd>lua require('spider').motion('ge')<CR>", mode = { "n", "o", "x" } },
    },
    opts = {
      subwordMovement = false,
      skipInsignificantPunctuation = true,
    },
  },

  {
    "ibhagwan/fzf-lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    cmd = "FzfLua",

    keys = {
      -- 全项目代码内容 fuzzy search
      {
        "<leader>fa",
        function()
          require("fzf-lua").grep_project()
        end,
        desc = "Search Project Lines",
      },

      -- 实时正则搜索
      {
        "<leader>sG",
        function()
          require("fzf-lua").live_grep()
        end,
        desc = "Live Grep",
      },

      -- 搜索光标下单词
      {
        "<leader>sw",
        function()
          require("fzf-lua").grep_cword()
        end,
        desc = "Search Word",
      },

      -- 搜索可视选择
      {
        "<leader>sw",
        function()
          require("fzf-lua").grep_visual()
        end,
        mode = "v",
        desc = "Search Selection",
      },

      -- 文件搜索
      {
        "<leader>sf",
        function()
          require("fzf-lua").files()
        end,
        desc = "Find Files",
      },

      -- Buffer 搜索
      {
        "<leader>sb",
        function()
          require("fzf-lua").buffers()
        end,
        desc = "Find Buffers",
      },

      -- 帮助文档
      {
        "<leader>sh",
        function()
          require("fzf-lua").helptags()
        end,
        desc = "Help Tags",
      },

      -- 最近打开文件
      {
        "<leader>sr",
        function()
          require("fzf-lua").oldfiles()
        end,
        desc = "Recent Files",
      },

      -- 恢复上一次搜索
      {
        "<leader>sR",
        function()
          require("fzf-lua").resume()
        end,
        desc = "Resume Search",
      },
    },

    opts = {
      -- 窗口：上下布局，下面 preview
      winopts = {
        height = 0.85,
        width = 0.90,
        row = 0.5,
        col = 0.5,
        border = "rounded",

        preview = {
          layout = "vertical",    -- 固定上下布局（列表在上，preview 在下）
          vertical = "down:45%",  -- preview 占下方 45%
        },
      },

      -- FZF 全局参数
      fzf_opts = {
        ["--layout"] = "reverse",
        ["--border"] = "none",
        ["--info"] = "inline-right",
        ["--height"] = "100%",
        ["--multi"] = true,
        ["--highlight-line"] = true,
        -- jump mode: 按 ctrl-j 后每行出现字母标签，按字母跳转
        -- jump-accept: 跳转后同时直接打开（单键完成选择）
        ["--bind"] = "ctrl-j:jump,ctrl-J:jump-accept",
        -- 自定义标签字符（默认用 abcdefghijklmnopqrstuvwxyz0123456789）
        ["--jump-labels"] = "fjdksla;vmreiwoc",
      },

      -- 路径展示：截断至最近 3 段，适合 Java 长包名路径
      path_shorten = 1,  -- 把父级目录缩成首字母（如 c/m/j/f/M.java）

      -- 搜索配置
      grep = {
        rg_opts = table.concat({
          "--column",
          "--line-number",
          "--no-heading",
          "--color=always",
          "--smart-case",
          "--max-columns=4096",
        }, " "),

        multiprocess = true,
        git_icons = false,
        file_icons = true,
      },

      -- 文件搜索
      files = {
        fd_opts = table.concat({
          "--color=never",
          "--type f",
          "--hidden",
          "--follow",
          "--exclude .git",
        }, " "),
        path_shorten = 1,  -- 文件搜索中同样缩短目录名
      },

      -- Buffer 搜索
      buffers = {
        sort_lastused = true,
        show_unloaded = true,
      },
    },
  },
}
