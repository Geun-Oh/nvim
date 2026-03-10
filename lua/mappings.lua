require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })

map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Explorer toggle" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>fc", "<cmd>Telescope commands<cr>", { desc = "Command palette" })
map("n", "<C-p>", "<cmd>Telescope find_files<cr>", { desc = "Find files" })

map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>xx", "<cmd>Telescope diagnostics bufnr=0<cr>", { desc = "Buffer diagnostics" })
map("n", "<leader>xX", "<cmd>Telescope diagnostics<cr>", { desc = "Workspace diagnostics" })
map("n", "<leader>xe", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>xq", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })

map("n", "gd", vim.lsp.buf.definition, { desc = "LSP definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "LSP declaration" })
map("n", "gr", vim.lsp.buf.references, { desc = "LSP references" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "LSP implementation" })
map("n", "K", vim.lsp.buf.hover, { desc = "LSP hover" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP rename" })
map("n", "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", { desc = "Document symbols" })
map("n", "<leader>lS", "<cmd>Telescope lsp_workspace_symbols<cr>", { desc = "Workspace symbols" })

map("n", "<leader>lf", function()
  local ok, conform = pcall(require, "conform")
  if ok then
    conform.format({ async = true, lsp_fallback = true })
    return
  end
  vim.lsp.buf.format({ async = true })
end, { desc = "Format file" })

map("n", "<leader>td", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Trouble diagnostics" })
map("n", "<leader>tD", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Trouble buffer diagnostics" })
map("n", "<leader>tq", "<cmd>Trouble qflist toggle<cr>", { desc = "Trouble quickfix" })
map("n", "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Trouble symbols" })
map("n", "<leader>o", "<cmd>AerialToggle right<cr>", { desc = "Outline toggle" })
map("n", "<leader>un", "<cmd>Noice dismiss<cr>", { desc = "Dismiss notifications" })

local function toggle_term(opts)
  local ok, term = pcall(require, "nvchad.term")
  if ok then
    term.toggle(opts)
    return
  end
  vim.cmd "terminal"
end

map({ "n", "t" }, "<A-i>", function()
  toggle_term({ pos = "float", id = "floatTerm" })
end, { desc = "Terminal float" })
map({ "n", "t" }, "<A-h>", function()
  toggle_term({ pos = "sp", id = "termHorz" })
end, { desc = "Terminal horizontal" })
map({ "n", "t" }, "<A-v>", function()
  toggle_term({ pos = "vsp", id = "termVert" })
end, { desc = "Terminal vertical" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Terminal normal mode" })

local function move_or_cycle(win_dir, buf_cmd)
  local wins = vim.api.nvim_tabpage_list_wins(0)
  if #wins > 1 then
    local current = vim.api.nvim_get_current_win()
    vim.cmd("wincmd " .. win_dir)
    if vim.api.nvim_get_current_win() ~= current then
      return
    end
  end
  vim.cmd(buf_cmd)
end

map("n", "<C-h>", function()
  move_or_cycle("h", "bprevious")
end, { desc = "Window left / previous buffer" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", function()
  move_or_cycle("l", "bnext")
end, { desc = "Window right / next buffer" })
