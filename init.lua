vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "nvchad.autocmds"

vim.schedule(function()
  require "mappings"
end)

-- Cache Lua modules (Neovim 0.10+)
vim.loader.enable()

vim.o.winbar = "      %{%v:lua.require'nvim-navic'.get_location()%}"

-- --- Enable Python provider ---
vim.g.loaded_python3_provider = nil

-- Point Neovim to project's Python.
-- Prefer active virtualenv; fall back to ./.venv if present.
local function set_python_host()
  local ve = os.getenv "VIRTUAL_ENV"
  local py = ve and (ve .. "/bin/python") or (vim.fn.getcwd() .. "/.venv/bin/python")
  if vim.fn.filereadable(py) == 1 then
    vim.g.python3_host_prog = py
  end
end

set_python_host()

vim.api.nvim_create_autocmd({ "VimEnter", "DirChanged" }, { callback = set_python_host })

-- Disable hover capability from Ruff in favor of Pyright
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_attach_disable_ruff_hover", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client == nil then
      return
    end
    if client.name == "ruff" then
      -- Disable hover in favor of Pyright
      client.server_capabilities.hoverProvider = false
    end
  end,
  desc = "LSP: Disable hover capability from Ruff",
})
