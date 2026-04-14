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
      local root = vim.fn.stdpath('data') .. '/lazy/markdown-preview.nvim'
      if vim.fn.executable('npm') == 1 then
        vim.fn.system('cd ' .. vim.fn.shellescape(root) .. ' && npm install')
        vim.fn.system('cd ' .. vim.fn.shellescape(root .. '/app') .. ' && npm install')
      else
        vim.fn['mkdp#util#install']()
      end
    end,
  },
}
