require("nvchad.configs.lspconfig").defaults()

local servers = { "lua_ls", "clangd", "pyright", "flake8", "cmake", "verible" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers

vim.lsp.config("pyright", {
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "standard", -- "off", "basic", "standard", "strict"
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
})

vim.lsp.set_log_level "OFF"
