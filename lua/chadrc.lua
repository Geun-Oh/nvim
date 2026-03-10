-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "community_material_high_contrast",
  hl_override = {
    Normal = { fg = "#D4D8DC" },
    NormalNC = { fg = "#D4D8DC" },

    WinSeparator = { fg = "#546E7A" },
    VertSplit = { fg = "#546E7A" },

    NormalFloat = { bg = "#1E1E1E" },
    FloatBorder = { fg = "#717CB4", bg = "#1E1E1E" },

    NvimTreeNormal = { bg = "#212121" },
    NvimTreeNormalNC = { bg = "#212121" },
    NvimTreeEndOfBuffer = { fg = "#212121", bg = "#212121" },
    NvimTreeWinSeparator = { fg = "#717CB4", bg = "#212121" },
    NvimTreeCursorLine = { bg = "#2C2C2C" },
    NvimTreeGitDirty = { fg = "#FFCB6B" },
    NvimTreeGitDeleted = { fg = "#E8A07E" },
    NvimTreeRootFolder = { fg = "#82AAFF", bold = true },

    TroubleNormal = { bg = "#212121" },
    TroubleLocation = { fg = "#89DDFF" },
    TroublePreview = { fg = "#82AAFF" },
    TroubleFile = { fg = "#82AAFF" },
    TroubleWarning = { fg = "#FFCB6B" },
    TroubleHint = { fg = "#89DDFF" },
    TroubleInformation = { fg = "#82AAFF" },

    AerialNormal = { bg = "#212121" },
    AerialBorder = { fg = "#717CB4", bg = "#212121" },
    AerialLine = { bg = "#2C2C2C" },
    AerialLineNC = { bg = "#212121" },

    DiagnosticWarn = { fg = "#FFCB6B" },
    DiagnosticError = { fg = "#E58D8D" },
    DiagnosticHint = { fg = "#89DDFF" },
    DiagnosticInfo = { fg = "#82AAFF" },

    GitSignsDelete = { fg = "#E8A07E" },
    GitSignsChangeDelete = { fg = "#E8A07E" },
  },
}

M.ui = {
  cmp = {
    style = "atom_colored",
    icons_left = true,
  },
  telescope = {
    style = "bordered",
  },
  statusline = {
    theme = "default",
    separator_style = "block",
  },
  tabufline = {
    enabled = true,
    lazyload = false,
    bufwidth = 28,
  },
}

M.term = {
  float = {
    border = "rounded",
    width = 0.7,
    height = 0.65,
    row = 0.15,
    col = 0.15,
  },
}

return M
