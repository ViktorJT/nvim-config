local nvlsp = require "nvchad.configs.lspconfig"

-- Apply NvChad defaults (on_attach keybindings + capabilities) to all servers
vim.lsp.config("*", {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
})

-- Simple servers with no extra config
vim.lsp.enable { "html", "cssls", "lua_ls", "tailwindcss" }

-- ESLint: disable formatting (Conform handles it)
vim.lsp.config("eslint", {
  on_attach = function(client, bufnr)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.codeActionProvider = { resolveProvider = false }
    nvlsp.on_attach(client, bufnr)
  end,
  settings = {
    codeActionOnSave = { enable = false }, -- Conform already fixes
    format = false,
  },
})
vim.lsp.enable "eslint"

-- Ruff: linting only, no hover (Pyright handles hover)
vim.lsp.config("ruff", {
  on_attach = function(client, bufnr)
    client.server_capabilities.hoverProvider = false
    nvlsp.on_attach(client, bufnr)
  end,
})
vim.lsp.enable "ruff"

-- Pyright: type checking, defer linting/imports to Ruff
vim.lsp.config("pyright", {
  settings = {
    pyright = {
      disableOrganizeImports = true,
    },
    python = {
      disableTaggedDiagnostics = { "unnecessary" },
      analysis = {
        typeCheckingMode = "basic",
        diagnosticMode = "openFilesOnly",
        diagnosticSeverityOverrides = {
          reportUnusedVariable = "none", -- overlaps Ruff F841
          reportUnusedImport = "none", -- overlaps Ruff F401
          reportDuplicateImport = "none", -- overlaps Ruff F401/F811 cases
          reportUnnecessaryTypeIgnoreComment = "none",
          reportWildcardImportFromLibrary = "none",
          reportUnusedExpression = "none",
        },
      },
    },
  },
})
vim.lsp.enable "pyright"
