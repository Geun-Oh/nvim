return function(_, opts)
  opts = opts or {}

  opts.ensure_installed = {
    "bash",
    "css",
    "go",
    "html",
    "javascript",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "rust",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "yaml",
    "zig",
  }

  opts.highlight = vim.tbl_deep_extend("force", opts.highlight or {}, {
    enable = true,
  })

  opts.indent = vim.tbl_deep_extend("force", opts.indent or {}, {
    enable = true,
  })

  opts.incremental_selection = vim.tbl_deep_extend("force", opts.incremental_selection or {}, {
    enable = true,
    keymaps = {
      init_selection = "<C-space>",
      node_incremental = "<C-space>",
      node_decremental = "<bs>",
      scope_incremental = false,
    },
  })

  return opts
end
