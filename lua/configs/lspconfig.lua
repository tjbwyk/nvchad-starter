require("nvchad.configs.lspconfig").defaults()

local servers = { "lua_ls", "clangd", "pylsp", "cmake", "verible" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers

vim.lsp.config("pylsp", {
    settings = {
    pylsp = {
      configurationSources = { "flake8" },
      plugins = {
        flake8 = { enabled = true },
        yapf = { enabled = true },
        pylsp_mypy = { enabled = true },
      },
    },
  },
})

vim.lsp.set_log_level("OFF")
