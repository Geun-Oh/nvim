return function(_, opts)
  opts = opts or {}

  opts.signs = {
    add = { text = "|" },
    change = { text = "|" },
    delete = { text = "_" },
    topdelete = { text = "^" },
    changedelete = { text = "~" },
    untracked = { text = ":" },
  }

  opts.current_line_blame = true
  opts.current_line_blame_opts = {
    delay = 300,
  }

  opts.preview_config = vim.tbl_deep_extend("force", opts.preview_config or {}, {
    border = "rounded",
  })

  return opts
end
