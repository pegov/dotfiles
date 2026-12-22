vim.o.hidden = true
vim.o.errorbells = false
vim.o.wrap = true
vim.o.breakindent = false
vim.o.swapfile = false

vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = "a"

vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "yes"
vim.o.updatetime = 250

vim.o.colorcolumn = "98"

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.syntax = "on"

vim.o.shortmess = vim.o.shortmess .. "c"

vim.opt.laststatus = 3

vim.opt.winbar = "%f"

vim.opt.langmap =
"ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz"

vim.opt.termguicolors = true

vim.o.linebreak = true
vim.o.tabstop = 2
vim.o.softtabstop = 0
vim.o.shiftwidth = 0
vim.o.expandtab = true
vim.o.smarttab = true
vim.o.smartindent = true
vim.o.autoindent = true

vim.o.winborder = "rounded"

vim.cmd([[
fun! TrimWhitespace()
    let l:save = winsaveview()
    keeppatterns %s/\s\+$//e
    call winrestview(l:save)
endfun

augroup SAVE
    autocmd!
    autocmd BufWritePre * :call TrimWhitespace()
augroup END
]])

-- Sync clipboard between OS and Neovim.
vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

-- Hide the snippet tabstop background color completely
vim.api.nvim_set_hl(0, "SnippetTabstop", { bg = "NONE" })

vim.diagnostic.config({ virtual_text = true })
