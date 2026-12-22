vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>so", ":so $MYVIMRC<CR>");

vim.keymap.set("n", "n", "v:count > 0 ? 'nzzzv' : 'n'", { expr = true, silent = true })
vim.keymap.set("n", "N", "v:count > 0 ? 'nzzzv' : 'N'", { expr = true, silent = true })

vim.keymap.set("i", ",", ",<C-g>u")
vim.keymap.set("i", ".", ".<C-g>u")
vim.keymap.set("i", "!", "!<C-g>u")
vim.keymap.set("i", "?", "?<C-g>u")
vim.keymap.set("i", "[", "[<C-g>u")
vim.keymap.set("i", "(", "(<C-g>u")
vim.keymap.set("i", "{", "{<C-g>u")

vim.cmd([[nnoremap <expr> k (v:count > 5 ? "m'" . v:count : "") . 'k']])
vim.cmd([[nnoremap <expr> j (v:count > 5 ? "m'" . v:count : "") . 'j']])

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set({ "n", "v" }, "<leader>y", '"+y')
vim.keymap.set({ "n", "v" }, "<leader>d", '"_d')
vim.keymap.set({ "n", "v" }, "<leader>p", '"_dP')

vim.keymap.set("n", "<C-q>", "<nop>")

vim.keymap.set("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = false })
end)
vim.keymap.set("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = false })
end)

vim.keymap.set("n", "ge", vim.diagnostic.open_float)
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist)

vim.keymap.set("n", "<C-j>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-k>", "<cmd>cprev<CR>zz")

local toggle_qf = function()
  local qf_exists = false
  for _, win in pairs(vim.fn.getwininfo()) do
    if win["quickfix"] == 1 then
      qf_exists = true
    end
  end
  if qf_exists == true then
    vim.cmd("cclose")
    return
  end
  if not vim.tbl_isempty(vim.fn.getqflist()) then
    vim.cmd("copen")
  end
end

vim.keymap.set("n", "<C-q>", toggle_qf)

vim.keymap.set("n", "<leader>j", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lprev<CR>zz")

vim.keymap.set("v", "<C-m>", "y<ESC>/<C-r>0<CR>Ncgn")
vim.keymap.set("n", "<C-m>", "cgn")
vim.keymap.set("v", "<C-f>", "y<ESC>/<C-r>0<CR>")

vim.keymap.set('n', '<leader>cl', function()
  local path = vim.fn.expand('%:.') -- Relative path from project root
  local line = vim.fn.line('.')     -- Current line number
  local result = path .. ':' .. line
  vim.fn.setreg('+', result)        -- Copy to system clipboard
  print('Copied: ' .. result)       -- Show confirmation message
end, { desc = 'Copy file path and line number' })

vim.keymap.set("x", "p", "P", { silent = true })
