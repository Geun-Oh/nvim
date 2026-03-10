return function(_, opts)
  opts = opts or {}

  opts.sync_root_with_cwd = true
  opts.respect_buf_cwd = true
  opts.update_focused_file = vim.tbl_deep_extend("force", opts.update_focused_file or {}, {
    enable = true,
    update_root = true,
  })

  opts.view = vim.tbl_deep_extend("force", opts.view or {}, {
    width = 36,
    relativenumber = true,
    preserve_window_proportions = true,
  })

  opts.renderer = vim.tbl_deep_extend("force", opts.renderer or {}, {
    root_folder_label = ":~:s?$?/..?",
    highlight_git = true,
    icons = {
      webdev_colors = true,
      show = {
        git = true,
        folder = true,
        file = true,
        folder_arrow = true,
      },
      glyphs = {
        default = "󰈚",
        symlink = "",
        folder = {
          default = "",
          empty = "",
          empty_open = "",
          open = "",
          symlink = "",
          symlink_open = "",
          arrow_open = "",
          arrow_closed = "",
        },
        git = {
          unstaged = "",
          staged = "S",
          unmerged = "",
          renamed = "➜",
          untracked = "U",
          deleted = "",
          ignored = "◌",
        },
      },
    },
  })

  opts.filters = vim.tbl_deep_extend("force", opts.filters or {}, {
    dotfiles = false,
    git_ignored = false,
  })

  opts.git = vim.tbl_deep_extend("force", opts.git or {}, {
    ignore = false,
  })

  return opts
end
