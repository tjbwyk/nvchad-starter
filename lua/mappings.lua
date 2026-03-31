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

-- Copilot
-- map("n", "<leader>cc", "<cmd> CopilotChatToggle <cr>", { desc = "Toggle Copilot Chat" })
-- map(
--   "v",
--   "<leader>ce",
--   "<cmd> CopilotChatExplain <cr>",
--   { desc = "Write detailed explanation of selected code as paragraphs" }
-- )
-- map(
--   "v",
--   "<leader>cr",
--   "<cmd> CopilotChatReview <cr>",
--   { desc = "Comprehensive code review with line-specific issue reporting" }
-- )
-- map(
--   "v",
--   "<leader>cf",
--   "<cmd> CopilotChatFix <cr>",
--   { desc = "Identify problems and rewrite code with fixes and explanation" }
-- )
-- map(
--   "v",
--   "<leader>co",
--   "<cmd> CopilotChatOptimize <cr>",
--   { desc = "Improve performance and readability with optimization strategy" }
-- )
-- map("v", "<leader>cd", "<cmd> CopilotChatDocs <cr>", { desc = "Add documentation comments to selected code" })
-- map("v", "<leader>ct", "<cmd> CopilotChatTests <cr>", { desc = "Generate tests for selected code" })
-- map(
--   "n",
--   "<leader>cm",
--   "<cmd> CopilotChatCommit <cr>",
--   { desc = "Generate commit message with commitizen convention from staged changes" }
-- )

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

local nomap = vim.keymap.del

nomap("n", "<Tab>")
nomap("n", "<S-Tab>")
