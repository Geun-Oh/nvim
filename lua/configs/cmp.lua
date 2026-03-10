return function(_, opts)
  local cmp = require "cmp"

  opts = opts or {}
  opts.completion = {
    completeopt = "menu,menuone,noinsert",
  }

  opts.window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  }

  local mapping = opts.mapping or cmp.mapping.preset.insert({})
  mapping["<C-Space>"] = cmp.mapping.complete()
  mapping["<CR>"] = cmp.mapping.confirm({ select = false })
  opts.mapping = mapping

  return opts
end
