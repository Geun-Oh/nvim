return function(_, opts)
  opts = opts or {}
  opts.background_colour = "#000000"
  opts.fps = 60
  opts.render = "compact"
  opts.stages = "fade"
  opts.timeout = 2500
  opts.top_down = false
  return opts
end
