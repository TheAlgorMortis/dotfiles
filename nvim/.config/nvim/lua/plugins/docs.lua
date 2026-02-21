return {
  {
    'danymat/neogen',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = true,
    keys = {
      {
        '<leader>cn',
        function()
          require('neogen').generate()
        end,
        desc = 'Neogen: doc comment',
      },
    },
  },
  {
    'kkoomen/vim-doge',
    build = ':call doge#install()',
    init = function()
      vim.g.doge_doc_standard_java = 'javadoc'
      vim.g.doge_doc_standard_javascript = 'jsdoc'
      vim.g.doge_doc_standard_typescript = 'tsdoc'
    end,
    keys = {
      { '<leader>cj', '<Plug>(doge-generate)', mode = { 'n', 'x' }, desc = 'DoGe: Generate doc' },
    },
  },
  {
    'JoosepAlviste/nvim-ts-context-commentstring',
    event = 'VeryLazy',
    config = function()
      require('ts_context_commentstring').setup({})
      local ok, comment = pcall(require, 'Comment')
      if ok then
        comment.setup({
          pre_hook = function(ctx)
            local U = require('Comment.utils')
            local t = ctx.ctype == U.ctype.line and '__default' or '__multiline'
            return require('ts_context_commentstring.internal').calculate_commentstring({ key = t })
          end,
        })
      end
    end,
  },
}
