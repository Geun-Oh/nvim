-- Based on Community Material Theme High Contrast palette
-- Source reference: myambitions/vsc-community-material-theme

local M = {}

M.base_30 = {
  white = "#D4D8DC",
  darker_black = "#1A1A1A",
  black = "#212121",
  black2 = "#252525",
  one_bg = "#2C2C2C",
  one_bg2 = "#333333",
  one_bg3 = "#3D3D3D",
  grey = "#4A4A4A",
  grey_fg = "#565656",
  grey_fg2 = "#606060",
  light_grey = "#7A7A7A",
  red = "#E57373",
  baby_pink = "#EE8E9A",
  pink = "#C792EA",
  line = "#546E7A",
  green = "#C3E88D",
  green1 = "#4EC9B0",
  vibrant_green = "#B9F27C",
  blue = "#82AAFF",
  nord_blue = "#89B4FA",
  yellow = "#FFCB6B",
  sun = "#FFD380",
  purple = "#C792EA",
  dark_purple = "#B480D6",
  teal = "#80CBC4",
  orange = "#E8A07E",
  cyan = "#89DDFF",
  statusline_bg = "#1A1A1A",
  lightbg = "#2A2A2A",
  pmenu_bg = "#80CBC4",
  folder_bg = "#82AAFF",
  accent = "#80CBC4",
}

M.base_16 = {
  base00 = "#212121",
  base01 = "#252525",
  base02 = "#2C2C2C",
  base03 = "#333333",
  base04 = "#3D3D3D",
  base05 = "#D4D8DC",
  base06 = "#DCE0E4",
  base07 = "#E4E8EC",
  base08 = "#E57373",
  base09 = "#E8A07E",
  base0A = "#FFCB6B",
  base0B = "#C3E88D",
  base0C = "#89DDFF",
  base0D = "#82AAFF",
  base0E = "#C792EA",
  base0F = "#80CBC4",
}

M.type = "dark"

M.polish_hl = {
  defaults = {
    WinSeparator = { fg = M.base_30.line },
    VertSplit = { fg = M.base_30.line },
    CursorLine = { bg = "#263238" },
    Visual = { bg = "#3A4452" },
  },
  treesitter = {
    ["@keyword"] = { fg = M.base_30.purple },
    ["@function"] = { fg = M.base_30.blue },
    ["@string"] = { fg = M.base_30.green },
    ["@type"] = { fg = M.base_30.yellow },
    ["@variable.parameter"] = { fg = M.base_30.orange },
  },
}

M = require("base46").override_theme(M, "community_material_high_contrast")

return M
