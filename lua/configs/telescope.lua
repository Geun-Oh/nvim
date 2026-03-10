return function(_, opts)
  local actions = require "telescope.actions"

  opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
    sorting_strategy = "ascending",
    prompt_prefix = "  ",
    selection_caret = "  ",
    layout_strategy = "horizontal",
    layout_config = {
      prompt_position = "top",
      width = 0.92,
      height = 0.88,
      preview_width = 0.55,
    },
    file_ignore_patterns = {
      "node_modules",
      ".git/",
      "dist/",
      "build/",
      "%.lock",
    },
    mappings = {
      i = {
        ["<C-j>"] = actions.move_selection_next,
        ["<C-k>"] = actions.move_selection_previous,
        ["<Esc>"] = actions.close,
      },
    },
  })

  opts.pickers = vim.tbl_deep_extend("force", opts.pickers or {}, {
    find_files = {
      hidden = true,
    },
    buffers = {
      sort_mru = true,
      ignore_current_buffer = true,
    },
    diagnostics = {
      theme = "ivy",
      initial_mode = "normal",
    },
    lsp_references = {
      initial_mode = "normal",
    },
  })

  return opts
end
