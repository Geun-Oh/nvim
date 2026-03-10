local sweep_model = vim.env.SWEEP_MODEL or "sweep-next-edit-1.5B"
local sweep_url = vim.env.SWEEP_API_URL or "http://127.0.0.1:4257"

return {
  provider = {
    type = "sweep",
    model = sweep_model,
    url = sweep_url,
  },
  behavior = {
    cursor_prediction = {
      enabled = true,
      auto_advance = false,
    },
    complete_in_insert = false,
    complete_in_normal = true,
  },
}
