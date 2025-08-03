local cmp = require("cmp")

-- Add copilot to your sources
local sources = {
  { name = "copilot", group_index = 2 },
  { name = "nvim_lsp", group_index = 2 },
  { name = "luasnip", group_index = 2 },
  { name = "buffer", group_index = 2 },
  { name = "nvim_lua", group_index = 2 },
  { name = "path", group_index = 2 },
}

-- Better sorting
local sorting = {
  priority_weight = 2,
  comparators = {
    require("copilot_cmp.comparators").prioritize,
    cmp.config.compare.offset,
    cmp.config.compare.exact,
    cmp.config.compare.score,
    cmp.config.compare.recently_used,
    cmp.config.compare.locality,
    cmp.config.compare.kind,
    cmp.config.compare.sort_text,
    cmp.config.compare.length,
    cmp.config.compare.order,
  },
}

-- Optimize for faster suggestions
vim.g.copilot_proxy_strict_ssl = false
vim.g.copilot_assume_mapped = true

-- Increase timeout for better suggestions
vim.g.copilot_idle_delay = 50 -- milliseconds

-- Better file context
vim.opt.updatetime = 100 -- Faster CursorHold events

-- Ensure sufficient context for Copilot
vim.opt.maxmempattern = 5000

-- Auto-commands for better context
vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
  callback = function()
    -- Force Copilot to re-evaluate context more frequently
    if vim.fn.exists(":Copilot") > 0 then
      vim.schedule(function()
        vim.cmd("silent! Copilot status")
      end)
    end
  end,
})
