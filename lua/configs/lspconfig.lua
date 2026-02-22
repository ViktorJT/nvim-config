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

-- Ruff = linting only (no hover), quick-fix & organize imports via Conform/ruff
lspconfig.ruff.setup {
  on_attach = function(client, bufnr)
    client.server_capabilities.hoverProvider = false -- prefer Pyright hover
    nvlsp.on_attach(client, bufnr)
  end,
  capabilities = nvlsp.capabilities,
}

-- Pyright = type checking, no overlapping lint
require("lspconfig").pyright.setup {
  settings = {
    pyright = {
      -- Ruff will do organize-imports
      disableOrganizeImports = true,
    },
    python = {
      disableTaggedDiagnostics = { "unnecessary" },
      analysis = {
        -- Keep type checking, but don’t duplicate Ruff’s lint
        typeCheckingMode = "basic",
        diagnosticMode = "openFilesOnly",
        diagnosticSeverityOverrides = {
          reportUnusedVariable = "none", -- overlaps Ruff F841
          reportUnusedImport = "none", -- overlaps Ruff F401
          reportDuplicateImport = "none", -- overlaps Ruff F401/F811 cases
          reportUnnecessaryTypeIgnoreComment = "none",
          reportWildcardImportFromLibrary = "none",
          reportUnusedExpression = "none", -- if Pyright emits this in your setup
        },
      },
    },
  },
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
