-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "catppuccin",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

-- M.nvdash = { load_on_startup = true }

M.ui = {
  tabufline = {
    -- treeOffset pads the tabufline above the file tree; keep it last so the
    -- pad lands on the right, where nvim-tree now is
    order = { "buffers", "tabs", "btns", "treeOffset" },
  },
}

return M
