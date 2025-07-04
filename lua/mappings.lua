require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })

map("n", "<leader>x", ":close<CR>", { desc = "Close window" })

map("n", "<leader>v", ":vsplit<CR>", { desc = "Split window vertically" })
map("n", "<leader>h", ":split<CR>", { desc = "Split window horizontally" })

map("n", "<C-d>", "<C-d>zz", { desc = "Move down half-page" })
map("n", "<C-u>", "<C-u>zz", { desc = "Move up half-page" })

map("i", "jk", "<ESC>")
map("i", "<C-s>", "<Esc>:w<CR>", { desc = "Save file in insert mode" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

map({ "n", "x" }, "j", "gj", { desc = "Down (display line)" })
map({ "n", "x" }, "k", "gk", { desc = "Up (display line)" })

map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })

map("n", "<leader>dd", "<cmd>Telescope diagnostics bufnr=0<CR>", { desc = "Diagnostics (buffer)" })
map("n", "<leader>dp", "<cmd>Telescope diagnostics<CR>", { desc = "Diagnostics (project)" })
map("n", "<leader>dl", function()
  vim.diagnostic.open_float(nil, {
    scope = "line",
    border = "none",
    source = "if_many",
    header = "",
    prefix = "",
    focusable = false,
    relative = "cursor", -- position near cursor
  })
end, { desc = "Diagnostics (line)" })

-- Disabling defaults
map("n", "q", "<nop>", { desc = "Disable macro recording" })
-- map("n", "Q", "<nop>", { desc = "Disable macro replay" })
-- map("n", "<leader>ds", "<nop>", { desc = "Disabled (use Telescope diagnostics instead)" })

-- Disable default terminal mapping
map("n", "<D-M-i>", "<nop>", { desc = "Disable default terminal" })
map("t", "<D-M-i>", "<nop>", { desc = "Disable default terminal" })
map("n", "@", "<nop>", { desc = "Disable macro execution" })
