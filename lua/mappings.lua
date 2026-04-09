require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Resize windows
map("n", "<C-k>", "<cmd> resize +2 <cr>", { desc = "Increase window height" })
map("n", "<C-j>", "<cmd> resize -2 <cr>", { desc = "Decrease window height" })
map("n", "<C-l>", "<cmd> vertical resize +2 <cr>", { desc = "Increase window width" })
map("n", "<C-h>", "<cmd> vertical resize -2 <cr>", { desc = "Decrease window width" })

-- LSP
map("n", "<leader>a", "<cmd> LspClangdSwitchSourceHeader <cr>", { desc = "Switch Source/Header (C/C++)" })
map("n", "<leader>ca", "<cmd> lua vim.lsp.buf.code_action() <cr>", { desc = "LSP Code Action" })

-- Telescope
map("n", "<leader>fr", "<cmd> Telescope resume <cr>", { desc = "Resume last search" })

-- CodeCompanion
map({ "n", "v" }, "<leader>cc", "<cmd> CodeCompanionChat Toggle <cr>", { desc = "Toggle CodeCompanion chat" })
map({ "n", "v" }, "<leader>cp", "<cmd> CodeCompanionActions <cr>", { desc = "Open CodeCompanion actions" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

local nomap = vim.keymap.del

nomap("n", "<Tab>")
nomap("n", "<S-Tab>")
