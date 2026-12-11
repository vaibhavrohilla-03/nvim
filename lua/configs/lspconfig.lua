require("nvchad.configs.lspconfig").defaults()

local devcontainers = require "devcontainers"
local servers = { "html", "cssls", "clangd" }
for _, name in ipairs(servers) do
  -- run the server inside a running devcontainer when root_dir has .devcontainer/
  vim.lsp.config(name, { cmd = devcontainers.lsp_cmd(vim.lsp.config[name].cmd) })
end
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
