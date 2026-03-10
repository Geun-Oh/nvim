return function(_, opts)
  opts = opts or {}

  opts.cmdline = vim.tbl_deep_extend("force", opts.cmdline or {}, {
    enabled = true,
    view = "cmdline_popup",
  })

  opts.messages = vim.tbl_deep_extend("force", opts.messages or {}, {
    enabled = true,
    view = "notify",
  })

  opts.popupmenu = vim.tbl_deep_extend("force", opts.popupmenu or {}, {
    enabled = true,
    backend = "nui",
  })

  opts.lsp = vim.tbl_deep_extend("force", opts.lsp or {}, {
    progress = { enabled = true },
    hover = { enabled = false },
    signature = {
      enabled = false,
      auto_open = {
        enabled = false,
        trigger = false,
        luasnip = false,
      },
    },
  })

  opts.presets = vim.tbl_deep_extend("force", opts.presets or {}, {
    command_palette = true,
    long_message_to_split = true,
    lsp_doc_border = true,
  })

  return opts
end
