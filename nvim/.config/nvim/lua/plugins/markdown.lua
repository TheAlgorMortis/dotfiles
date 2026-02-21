return {
  {
    'iamcco/markdown-preview.nvim',
    cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
    ft = { 'markdown' },
    keys = {
      {
        '<leader>mp',
        '<cmd>MarkdownPreviewToggle<CR>',
        ft = 'markdown',
        desc = 'Markdown Preview',
      },
      {
        '<leader>ms',
        '<cmd>MarkdownPreviewStop<CR>',
        ft = 'markdown',
        desc = 'Markdown Stop Preview',
      },
    },
    init = function()
      vim.g.mkdp_auto_start = 0
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_filetypes = { 'markdown' }
    end,
    build = function()
      vim.fn['mkdp#util#install']()
    end,
  },
}
