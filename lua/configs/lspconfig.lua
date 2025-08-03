require("nvchad.configs.lspconfig").defaults()

local lspconfig = require("lspconfig")

local servers = { "html", "cssls", "gopls", "ts_ls", "jdtls", "pyright", "bashls", "htmx" }

lspconfig.servers = servers

local on_attach = function(client, bufnr)
  -- Enable document highlight if supported
  if client.supports_method("textDocument/documentHighlight") then
    local group = vim.api.nvim_create_augroup("lsp_document_highlight", { clear = false })
    vim.api.nvim_clear_autocmds({ group = group, buffer = bufnr })

    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
      group = group,
      buffer = bufnr,
      callback = function()
        vim.lsp.buf.document_highlight()
      end,
    })

    vim.api.nvim_create_autocmd({ "CursorMoved", "cursorMovedI" }, {
      group = group,
      buffer = bufnr,
      callback = function()
        vim.lsp.buf.clear_references()
      end,
    })
  end
end

-- default config for all LSPs
vim.lsp.config("*", {
  root_markers = { ".git" },
  on_attach = on_attach,
  capabilities = {
    textDocument = {
      completion = {
        completionItem = {
          snippetSupport = true,
        },
      },
    },
  },
})

-- gopls custom configuration
vim.lsp.config.gopls = {
  cmd = {
    "gopls",
  },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  on_attach = on_attach,

  settings = {
    gopls = {
      -- Analysis settings
      analyses = {
        unusedparams = true,
        unusedwrite = true,
        unusedvariable = true,
      },

      -- Code completion
      completeUnimported = true,
      usePlaceholders = true,
      deepCompletion = true,

      -- Hover and docs
      hoverKind = "FullDocumentation",
      linkTarget = "pkg.go.dev",
      linksInHover = true,

      -- Inlay hints
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypesParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },

      -- Semantic tokens
      semanticTokens = true,

      -- Code lens
      codelenses = {
        gc_details = false,
        generate = true,
        regenerate_cgo = true,
        run_govulncheck = true,
        test = true,
        tidy = true,
        upgrade_dependency = true,
        vendor = true,
      },

      -- Template support
      templateExtensions = { "tmpl", "gotmpl", "tpl" },

      -- Diagnostic settings
      diagnosticsDelay = "250ms",
      symbolMatcher = "fuzzy", -- or "caseSensitive", "caseInsensitive"
      symbolStyle = "dynamic", -- or "full", "package"
    },
  },
}

-- Testing copilot
vim.g.copilot_filetypes = {
  ["*"] = false,
  ["javascript"] = true,
  ["typescript"] = true,
  ["lua"] = true,
  ["java"] = true,
  ["go"] = true,
  ["python"] = true,
}

vim.api.nvim_create_autocmd("Filetype", {
  pattern = { "javascript", "typescript", "lua", "java", "go", "python" },
  callback = function()
    vim.b.copilot_enable = true
  end,
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
