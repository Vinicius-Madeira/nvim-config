local lspconfig = package.loaded["lspconfig"]

-- List of servers to ignore during install (i.e already installed on the system)
local ignore_install = {}

-- Helper function to find if values is in table
local function table_contains(table, value)
  for _, v in ipairs(table) do
    if v == value then
      return true
    end
  end
  return false
end

-- Build a list of lsp servers to install minus the ignored list
local all_servers = {}
for _, s in ipairs(lspconfig.servers) do
  if not table_contains(ignore_install, s) then
    table.insert(all_servers, s)
  end
end

require("mason-lspconfig").setup({
  ensure_installed = all_servers,
  automatic_installation = false,
})
