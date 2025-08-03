local options = {
  ensure_installed = {
    "bash",
    "fish",
    "html",
    "css",
    "javascript",
    "typescript",
    "go",
    "gomod",
    "gosum",
    "gowork",
    "gotmpl",
    "java",
    "python",
    "sql",
    "templ",
    "prisma",
    "json",
    "lua",
    "luadoc",
    "markdown",
    "printf",
    "toml",
    "vim",
    "vimdoc",
    "yaml",
  },

  highlight = {
    enable = true,
    use_languagetree = true,
  },

  indent = { enable = true },
}

require("nvim-treesitter.configs").setup(options)
