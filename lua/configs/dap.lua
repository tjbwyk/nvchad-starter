local dap = require "dap"

local map = vim.keymap.set

-- copy from https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/plugins/extras/dap/core.lua
---@param config {type?:string, args?:string[]|fun():string[]?}
local function get_args(config)
  local args = type(config.args) == "function" and (config.args() or {}) or config.args or {} --[[@as string[] | string ]]
  local args_str = type(args) == "table" and table.concat(args, " ") or args --[[@as string]]

  config = vim.deepcopy(config)
  ---@cast args string[]
  config.args = function()
    local new_args = vim.fn.expand(vim.fn.input("Run with args: ", args_str)) --[[@as string]]
    if config.type and config.type == "java" then
      ---@diagnostic disable-next-line: return-type-mismatch
      return new_args
    end
    return require("dap.utils").splitstr(new_args)
  end
  return config
end

map("n", "<leader>dB", function()
  dap.set_breakpoint(vim.fn.input "Breakpoint condition: ")
end, { desc = "Breakpoint Condition" })
map("n", "<leader>db", function()
  dap.toggle_breakpoint()
end, { desc = "Toggle Breakpoint" })
map("n", "<leader>dc", function()
  dap.continue()
end, { desc = "Run/Continue" })
map("n", "<leader>da", function()
  dap.continue { before = get_args }
end, { desc = "Run with Args" })
map("n", "<leader>dC", function()
  dap.run_to_cursor()
end, { desc = "Run to Cursor" })
map("n", "<leader>dg", function()
  dap.goto_()
end, { desc = "Go to Line" })
map("n", "<leader>di", function()
  dap.step_into()
end, { desc = "Step Into" })
map("n", "<leader>dj", function()
  dap.down()
end, { desc = "Down" })
map("n", "<leader>dk", function()
  dap.up()
end, { desc = "Up" })
map("n", "<leader>dl", function()
  dap.run_last()
end, { desc = "Run Last" })
map("n", "<leader>do", function()
  dap.step_out()
end, { desc = "Step Out" })
map("n", "<leader>dO", function()
  dap.step_over()
end, { desc = "Step Over" })
map("n", "<leader>dP", function()
  dap.pause()
end, { desc = "Pause" })
map("n", "<leader>dr", function()
  dap.repl.toggle()
end, { desc = "Toggle REPL" })
map("n", "<leader>ds", function()
  dap.session()
end, { desc = "Session" })
map("n", "<leader>dt", function()
  dap.terminate()
end, { desc = "Terminate" })
