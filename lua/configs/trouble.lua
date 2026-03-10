return function(_, opts)
  opts = opts or {}
  opts.auto_close = false
  opts.auto_open = false
  opts.focus = true
  opts.follow = true
  opts.use_diagnostic_signs = true
  return opts
end
