require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Resize windows
map({ "i", "n" }, "<C-k>", "<cmd> resize +2 <cr>", { desc = "Increase window height" })
map({ "i", "n" }, "<C-j>", "<cmd> resize -2 <cr>", { desc = "Decrease window height" })
map(
  { "i", "n" },
  "<C-l>",
  "<cmd> vertical resize +2 <cr>",
  { desc = "Increase window width" }
)
map(
  { "i", "n" },
  "<C-h>",
  "<cmd> vertical resize -2 <cr>",
  { desc = "Decrease window width" }
)

-- LSP
map("n", "<leader>a", "<cmd> LspClangdSwitchSourceHeader <cr>", { desc = "Switch Source/Header (C/C++)" })

-- Telescope
map("n", "<leader>fr", "<cmd> Telescope resume <cr>", { desc = "Resume last search" })

-- Copilot
map("n", "<leader>cc", "<cmd> CopilotChatToggle <cr>", { desc = "Toggle Copilot Chat" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

local nomap = vim.keymap.del

nomap("n", "<Tab>")
nomap("n", "<S-Tab>")
