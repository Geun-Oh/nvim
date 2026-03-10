local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    go = { "goimports", "gofmt" },
    rust = { "rustfmt" },
    javascript = { "prettierd", "prettier" },
    javascriptreact = { "prettierd", "prettier" },
    typescript = { "prettierd", "prettier" },
    typescriptreact = { "prettierd", "prettier" },
    json = { "prettierd", "prettier" },
    yaml = { "prettierd", "prettier" },
    html = { "prettierd", "prettier" },
    css = { "prettierd", "prettier" },
    markdown = { "prettierd", "prettier" },
    sh = { "shfmt" },
    zsh = { "shfmt" },
    toml = { "taplo" },
    zig = { "zigfmt" },
  },

  format_on_save = function(bufnr)
    local max_filesize = 1024 * 1024
    local uv = vim.uv or vim.loop
    local ok, stats = pcall(uv.fs_stat, vim.api.nvim_buf_get_name(bufnr))
    if ok and stats and stats.size > max_filesize then
      return nil
    end

    return {
      timeout_ms = 800,
      lsp_fallback = true,
    }
  end,
}

return options
