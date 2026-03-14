require "nvchad.options"

-- Use OSC 52 over SSH (Pi), native clipboard locally (MacBook)
if os.getenv "SSH_TTY" then
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = require("vim.ui.clipboard.osc52").copy "+",
      ["*"] = require("vim.ui.clipboard.osc52").copy "*",
    },
    paste = {
      ["+"] = require("vim.ui.clipboard.osc52").paste "+",
      ["*"] = require("vim.ui.clipboard.osc52").paste "*",
    },
  }
end
vim.opt.clipboard = "unnamedplus"

-- 'Hybrid' line numbers (relative + current line)
vim.wo.number = true
vim.wo.relativenumber = true

-- Break long words at sensible places instead of in the middle
vim.opt.linebreak = true

-- When wrapping is on, keep a few screen lines of context while scrolling
vim.opt.scrolloff = 4

-- More intuitive search navigation
vim.opt.inccommand = "split" -- live‐preview :%s///

-- Case-insensitive *unless* your search pattern has caps
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Indent with < and > in visual mode keeps selection
vim.opt.smartindent = true

-- Persistent undo across sessions
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath "state" .. "/undo"

-- Don’t redraw while executing macros/large joins
-- vim.opt.lazyredraw = true

-- Faster completion menu rendering
-- vim.opt.pumheight = 15
-- vim.opt.pumblend = 10

-- Enable Lua byte-code loader cache (0.10+)
-- if vim.loader then
--   vim.loader.enable()
-- end

vim.diagnostic.config {
  virtual_text = false,
  signs = true,
  underline = true,
  float = {
    border = "rounded",
    source = "if_many",
    header = "",
    prefix = "",
  },
  update_in_insert = false,
}

vim.api.nvim_create_autocmd("CursorHold", {
  buffer = 0,
  callback = function()
    vim.diagnostic.open_float(nil, { focusable = false })
  end,
})

-- Enable treesitter highlighting for all filetypes
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Inlay hints on by default (0.10+)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    if vim.lsp.inlay_hint then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end,
})
