return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    -- main branch needs nvim 0.12 + tree-sitter CLI; we run 0.11, so stay on master
    branch = "master",
    opts = function()
      local opts = require "nvchad.configs.treesitter" -- also loads base46 syntax cache
      opts.ensure_installed = { "c", "cpp", "lua", "luadoc", "printf", "vim", "vimdoc" }
      return opts
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = function ()
      return require "configs.nvimtree"
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    opts = function(_, opts)
      local actions = require "telescope.actions"
      local m = opts.defaults.mappings
      m.i = m.i or {}
      m.n = m.n or {}
      m.i["<C-j>"] = actions.move_selection_next
      m.i["<C-k>"] = actions.move_selection_previous
      m.i["<C-n>"] = false
      m.i["<C-p>"] = false
      m.n["<C-j>"] = actions.move_selection_next
      m.n["<C-k>"] = actions.move_selection_previous
      return opts
    end,
  },
}
