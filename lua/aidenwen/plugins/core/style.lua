-- Purpose: Random options for lua.

local set = vim.opt
set.guicursor = "n-v-i-c:block-Cursor"
set.nu = true
set.relativenumber = true

set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4

set.smartindent = true

set.termguicolors = true

set.scrolloff = 8

set.updatetime = 50

vim.cmd('autocmd BufEnter * set formatoptions-=cro')

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "tex", "markdown", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
  end,
})

vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
