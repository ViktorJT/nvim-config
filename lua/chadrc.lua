-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v2.5/lua/nvconfig.lua

---@type ChadrcConfig
local M = {}

---@type Base46Config
M.base46 = {
  -- hl_override = {
  --   NavicIconsArray = { fg = "nord_blue"}
  -- },
  theme = "nord",
  integrations = { "navic" },

  hl_override = (function()
    local icons = {
      "Reference",
      "Color",
      "Interface",
      "File",
      "Class",
      "Unit",
      "Enum",
      "Property",
      "Module",
      "Folder",
      "Constructor",
      "Method",
      "Keyword",
      "Type",
      "Structure",
      "Text",
      "Snippet",
      "Variable",
      "Field",
      "Identifier",
      "Function",
      "Constant",
      "Key",
      "Null",
      "Object",
      "Array",
      "Boolean",
      "Number",
      "String",
      "Package",
      "Namespace",
      "TypeParameter",
      "Operator",
      "Event",
      "Value",
      "Struct",
      "EnumMember",
    }

    local hl = {}

    for _, name in ipairs(icons) do
      hl["NavicIcons" .. name] = { bg = "NONE" }
    end

    -- Add other overrides
    hl.Comment = { italic = true }
    hl["@comment"] = { italic = true }

    hl.WinBar = { fg = "NONE", bg = "darker_black" }
    hl.WinBarNC = { fg = "NONE", bg = "darker_black" }

    hl.NavicText = { fg = "nord_blue", bg = "NONE" }
    hl.NavicSeparator = { link = "NvimTreeFolderArrowClosed" }
    hl.NavicIconsObject = { bg = "NONE", fg = "blue" }

    hl.FloatTitle = { link = "CmpSel" }

    return hl
  end)(),
}
M.nvdash = {
  load_on_startup = true,
  header = {
    "   ⣴⣶⣤⡤⠦⣤⣀⣤⠆     ⣈⣭⣿⣶⣿⣦⣼⣆          ",
    "    ⠉⠻⢿⣿⠿⣿⣿⣶⣦⠤⠄⡠⢾⣿⣿⡿⠋⠉⠉⠻⣿⣿⡛⣦       ",
    "          ⠈⢿⣿⣟⠦ ⣾⣿⣿⣷    ⠻⠿⢿⣿⣧⣄     ",
    "           ⣸⣿⣿⢧ ⢻⠻⣿⣿⣷⣄⣀⠄⠢⣀⡀⠈⠙⠿⠄    ",
    "          ⢠⣿⣿⣿⠈    ⣻⣿⣿⣿⣿⣿⣿⣿⣛⣳⣤⣀⣀   ",
    "   ⢠⣧⣶⣥⡤⢄ ⣸⣿⣿⠘  ⢀⣴⣿⣿⡿⠛⣿⣿⣧⠈⢿⠿⠟⠛⠻⠿⠄  ",
    "  ⣰⣿⣿⠛⠻⣿⣿⡦⢹⣿⣷   ⢊⣿⣿⡏  ⢸⣿⣿⡇ ⢀⣠⣄⣾⠄   ",
    " ⣠⣿⠿⠛ ⢀⣿⣿⣷⠘⢿⣿⣦⡀ ⢸⢿⣿⣿⣄ ⣸⣿⣿⡇⣪⣿⡿⠿⣿⣷⡄  ",
    " ⠙⠃   ⣼⣿⡟  ⠈⠻⣿⣿⣦⣌⡇⠻⣿⣿⣷⣿⣿⣿ ⣿⣿⡇ ⠛⠻⢷⣄ ",
    "      ⢻⣿⣿⣄   ⠈⠻⣿⣿⣿⣷⣿⣿⣿⣿⣿⡟ ⠫⢿⣿⡆     ",
    "       ⠻⣿⣿⣿⣿⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⡟⢀⣀⣤⣾⡿⠃     ",
    "                                   ",
    "                                   ",
  },
}

---@type UIConfig
M.ui = {
  theme = "nord",

  statusline = {
    theme = "default",
    separator_style = "round",
  },

  tabufline = {
    enabled = false,
  },
}

return M
