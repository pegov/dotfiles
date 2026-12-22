vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'rust', 'go', 'cpp', 'c' },
  callback = function()
    vim.treesitter.start()
  end,
})
