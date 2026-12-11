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
}
