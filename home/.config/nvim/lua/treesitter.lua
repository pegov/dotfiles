vim.api.nvim_create_autocmd('FileType', {
  pattern = {
    'bash',
    'c',
    'cpp',
    'go',
    'json',
    'lua',
    'markdown',
    'markdown_inline',
    'python',
    'rust',
    'tsx',
    'typescript',
  },
  callback = function()
    vim.treesitter.start()
  end,
})
