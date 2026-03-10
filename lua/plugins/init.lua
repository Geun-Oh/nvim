return {
  {
    "leonardcser/cursortab.nvim",
    event = "InsertEnter",
    build = "cd server && go build",
    opts = require "configs.cursortab",
  },

  {
    "stevearc/conform.nvim",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvimtools/none-ls.nvim",
    opts = function(_, opts)
      local nls = require "null-ls"
      opts.sources = vim.list_extend(opts.sources or {}, {
        nls.builtins.code_actions.gomodifytags,
        nls.builtins.code_actions.impl,
      })
      return opts
    end,
  },

  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "bash-language-server",
        "gopls",
        "jdtls",
        "json-lsp",
        "lua-language-server",
        "marksman",
        "prettierd",
        "rust-analyzer",
        "shfmt",
        "stylua",
        "taplo",
        "typescript-language-server",
        "yaml-language-server",
        "zls",
      },
    },
  },

  {
    "nvim-telescope/telescope.nvim",
    opts = require "configs.telescope",
  },

  {
    "nvim-tree/nvim-web-devicons",
    lazy = false,
    opts = {
      default = true,
      color_icons = true,
      strict = true,
      override_by_extension = {
        go = { icon = "", color = "#519aba", name = "Go" },
        rs = { icon = "", color = "#dea584", name = "Rust" },
        lua = { icon = "", color = "#51a0cf", name = "Lua" },
        py = { icon = "", color = "#ffbc03", name = "Python" },
        js = { icon = "", color = "#cbcb41", name = "Js" },
        ts = { icon = "", color = "#519aba", name = "Ts" },
        jsx = { icon = "", color = "#20c2e3", name = "Jsx" },
        tsx = { icon = "", color = "#1354bf", name = "Tsx" },
        java = { icon = "", color = "#cc3e44", name = "Java" },
        c = { icon = "", color = "#599eff", name = "C" },
        cpp = { icon = "", color = "#519aba", name = "Cpp" },
        h = { icon = "", color = "#a074c4", name = "Header" },
        md = { icon = "", color = "#519aba", name = "Markdown" },
        json = { icon = "", color = "#cbcb41", name = "Json" },
        yaml = { icon = "", color = "#6d8086", name = "Yaml" },
        yml = { icon = "", color = "#6d8086", name = "Yaml" },
        toml = { icon = "", color = "#6d8086", name = "Toml" },
        sh = { icon = "", color = "#4d5a5e", name = "Shell" },
        zig = { icon = "", color = "#f69a1b", name = "Zig" },
        zon = { icon = "", color = "#f69a1b", name = "ZigObjectNotation" },
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = require "configs.nvimtree",
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = require "configs.treesitter",
  },

  {
    "hrsh7th/nvim-cmp",
    opts = require "configs.cmp",
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = require "configs.gitsigns",
  },

  {
    "rcarriga/nvim-notify",
    opts = require "configs.notify",
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    opts = require "configs.noice",
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = require "configs.trouble",
  },

  {
    "stevearc/aerial.nvim",
    cmd = { "AerialToggle", "AerialOpen", "AerialClose", "AerialNavToggle" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = require "configs.aerial",
  },
}
