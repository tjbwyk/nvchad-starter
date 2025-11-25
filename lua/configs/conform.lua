local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    cpp = { "clang_format" },
    -- python = { "autopep8" },
  },

  fomatters = { autopep8 = { append_args = { "--max-line-length=120", "--ignore=F811,F401,W503,W504,E203,E126" } } },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
