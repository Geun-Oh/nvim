return function(_, opts)
  opts = opts or {}

  opts.attach_mode = "global"
  opts.backends = { "lsp", "treesitter", "markdown" }
  opts.layout = vim.tbl_deep_extend("force", opts.layout or {}, {
    min_width = 28,
    default_direction = "right",
  })
  opts.show_guides = true
  opts.filter_kind = false
  opts.highlight_on_hover = true

  return opts
end
