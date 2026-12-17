require "nvchad.mappings"
-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>a", "ggVG", { desc = "Select all" })

-- word motion on C-l / C-h (overrides NvChad window nav on these keys)
map("n", "<C-l>", "w", { desc = "word forward" })
map("n", "<C-h>", "b", { desc = "word back" })

-- term toggles: Alt+h/v are eaten by tmux root binds (bind -n M-h/M-v)
map("n", "<leader>tt", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "toggle horizontal terminal" })

map("n", "<leader>tv", function()
  require("nvchad.term").toggle { pos = "vsp", id = "vtoggleTerm" }
end, { desc = "toggle vertical terminal" })

map("n", "<leader>tf", function()
  require("nvchad.term").toggle { pos = "float", id = "floatTerm" }
end, { desc = "toggle floating terminal" })

map("n", "<space>fc", function ()
  require('telescope.builtin').find_files {
    cwd = vim.fn.stdpath("config")
  } end, { desc = "find in nvim configs"})
