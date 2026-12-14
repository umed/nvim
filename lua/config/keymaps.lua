-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

vim.api.nvim_create_user_command("CopyFullPath", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify('Copied "' .. path .. '" to the clipboard!')
end, {})

vim.api.nvim_create_user_command("CopyRelPath", function()
  local path = vim.fn.fnamemodify(vim.fn.expand("%"), ":.")
  vim.api.nvim_call_function("setreg", { "+", path })
  vim.notify('Copied "' .. path .. '" to the clipboard!')
end, {})

map("i", "jk", "<Esc>", { desc = "Exit insert mode" })

map("n", "cp", "<CMD>CopyRelPath<CR>", { desc = "copy relative file path" })
map("n", "cfp", "<CMD>CopyFullPath<CR>", { desc = "copy full file path" })
