-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

local lspconfig = require "lspconfig"

local servers = { "html", "cssls", "lua_ls", "tailwindcss" }
local nvlsp = require "nvchad.configs.lspconfig"

-- lsps with default config
for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
end

-- configuring single server
lspconfig.eslint.setup {
  on_attach = function(client, bufnr)
    client.server_capabilities.documentFormattingProvider = false -- fully disable lsp formatting
    client.server_capabilities.codeActionProvider.resolveProvider = false -- smaller payloads
    require("nvchad.configs.lspconfig").on_attach(client, bufnr)
  end,
  settings = {
    codeActionOnSave = { enable = false }, -- Conform already fixes
    format = false,
  },
  capabilities = nvlsp.capabilities,
}

-- using typescript-tools instead
-- lspconfig.ts_ls.setup {
--   on_attach = nvlsp.on_attach,
--   capabilities = nvlsp.capabilities,
--   init_options = {
--     preferences = {
--       disableSuggestions = true,
--     },
--   },
--   filetypes = {
--     "javascript",
--     "javascriptreact",
--     "javascript.jsx",
--     "typescript",
--     "typescriptreact",
--     "typescript.tsx",
--   },
-- }
