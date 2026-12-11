return -- lazy.nvim
{
  "folke/noice.nvim",
  event = "VeryLazy",
  opts = {
    -- nudge screen-centered views up from noice's default 50%
    views = {
      -- palette-style: a bit above center (default is 50%)
      cmdline_popup = { position = { row = "25%", col = "50%" } },
      popup = { position = "25%" },
    },
  },
  dependencies = {
    -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
    "MunifTanjim/nui.nvim",
    -- OPTIONAL:
    --   `nvim-notify` is only needed, if you want to use the notification view.
    --   If not available, we use `mini` as the fallback
    "rcarriga/nvim-notify",
    }
}

