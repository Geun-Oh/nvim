-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require "nvchad.configs.lspconfig"
local servers = {
  "lua_ls",
  "html",
  "cssls",
  "gopls",
  "zls",
  "rust_analyzer",
  "ts_ls",
  "jdtls",
  "jsonls",
  "yamlls",
  "bashls",
  "taplo",
  "marksman",
}

vim.diagnostic.config({
  virtual_text = {
    source = "if_many",
    spacing = 2,
    prefix = ">",
  },
  float = {
    border = "rounded",
    source = "if_many",
  },
  signs = true,
  underline = true,
  severity_sort = true,
  update_in_insert = false,
})

local function on_attach(client, bufnr)
  nvlsp.on_attach(client, bufnr)

  local map = vim.keymap.set

  map("n", "<2-LeftMouse>", function()
    vim.lsp.buf.definition()
  end, { buffer = bufnr, desc = "Mouse: go to definition" })

  map("n", "<MiddleMouse>", function()
    vim.lsp.buf.hover()
  end, { buffer = bufnr, desc = "Mouse: hover docs" })

  map({ "n", "v" }, "<2-RightMouse>", function()
    vim.lsp.buf.code_action()
  end, { buffer = bufnr, desc = "Mouse: code action" })

  if vim.lsp.inlay_hint and client.supports_method "textDocument/inlayHint" then
    local ok = pcall(vim.lsp.inlay_hint.enable, true, { bufnr = bufnr })
    if not ok then
      pcall(vim.lsp.inlay_hint.enable, bufnr, true)
    end
  end

  if client.supports_method "textDocument/documentHighlight" then
    local group = vim.api.nvim_create_augroup("lsp_document_highlight_" .. bufnr, { clear = true })
    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
      group = group,
      buffer = bufnr,
      callback = vim.lsp.buf.document_highlight,
    })
    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufLeave" }, {
      group = group,
      buffer = bufnr,
      callback = vim.lsp.buf.clear_references,
    })
  end
end

local server_settings = {
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = { globals = { "vim" } },
        completion = { callSnippet = "Replace" },
        hint = { enable = false },
      },
    },
  },
  gopls = {
    settings = {
      gopls = {
        gofumpt = true,
        hints = {
          assignVariableTypes = true,
          compositeLiteralFields = true,
          compositeLiteralTypes = true,
          constantValues = true,
          functionTypeParameters = true,
          parameterNames = true,
          rangeVariableTypes = true,
        },
        analyses = {
          fieldalignment = true,
          nilness = true,
          unusedparams = true,
          unusedwrite = true,
          useany = true,
        },
        codelenses = {
          generate = true,
          test = true,
          tidy = true,
          upgrade_dependency = true,
          vendor = true,
        },
        usePlaceholders = true,
        completeUnimported = true,
        staticcheck = true,
        semanticTokens = true,
        directoryFilters = { "-.git", "-.vscode", "-.idea", "-node_modules", "-.nvim" },
      },
    },
  },
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        checkOnSave = {
          command = "clippy",
          extraArgs = { "--no-deps" },
        },
        cargo = {
          allFeatures = true,
        },
        procMacro = {
          enable = true,
        },
      },
    },
  },
  ts_ls = {
    init_options = {
      hostInfo = "neovim",
    },
  },
  jsonls = {
    settings = {
      json = {
        validate = { enable = true },
      },
    },
  },
  yamlls = {
    settings = {
      yaml = {
        keyOrdering = false,
      },
    },
  },
}

local function build_server_config(server)
  return vim.tbl_deep_extend("force", {
    on_attach = on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }, server_settings[server] or {})
end

-- Neovim 0.11+ LSP API
if vim.lsp.config and vim.lsp.enable then
  for _, server in ipairs(servers) do
    vim.lsp.config(server, build_server_config(server))
    vim.lsp.enable(server)
  end
else
  local lspconfig = require "lspconfig"
  for _, server in ipairs(servers) do
    lspconfig[server].setup(build_server_config(server))
  end
end
