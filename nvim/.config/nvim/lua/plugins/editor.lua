return {
  'tpope/vim-sleuth',
  { 'numToStr/Comment.nvim', opts = {} },
  { 'bfredl/nvim-ipy' },
  { 'puremourning/vimspector' },
  { 'habamax/vim-godot' },
  {
    'mcauley-penney/tidy.nvim',
    opts = {
      filetype_exclude = { 'markdown', 'diff' },
    },
  },
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    opts = {
      indent = { char = '▏', tab_char = '▏', highlight = { 'IblIndent' } },
      whitespace = { highlight = { 'IblWhitespace' }, remove_blankline_trail = true },
      scope = { enabled = true, show_start = false, show_end = false, highlight = { 'IblScope' } },
      exclude = {
        filetypes = { 'help', 'lazy', 'mason', 'NvimTree', 'Trouble', 'alpha', 'dashboard', 'terminal' },
        buftypes = { 'terminal', 'nofile', 'quickfix', 'prompt' },
      },
    },
    config = function(_, opts)
      local hooks = require('ibl.hooks')
      hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
        local ok_palette, palette = pcall(require, 'algorchalk.palette')
        local c = ok_palette and palette or {
          dim = '#5c6370',
          border = '#4b5263',
          bracket = '#61afef',
        }

        vim.api.nvim_set_hl(0, 'IblIndent', { fg = '#2a2a2a', nocombine = true })
        vim.api.nvim_set_hl(0, 'IblWhitespace', { fg = '#1f2f1f', nocombine = true })
        vim.api.nvim_set_hl(0, 'IblScope', { fg = c.border, bold = true, nocombine = true })
      end)
      require('ibl').setup(opts)
    end,
  },
  {
    'xiyaowong/transparent.nvim',
    config = true,
    keys = {
      {
        '<leader>ut',
        function()
          require('transparent').toggle()
        end,
        desc = 'Toggle transparency',
      },
    },
  },
  {
    'norcalli/nvim-colorizer.lua',
    event = 'BufReadPost',
    config = function()
      require('colorizer').setup()
    end,
  },
  {
    'folke/trouble.nvim',
    cmd = { 'Trouble' },
    opts = {},
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics' },
    },
  },
  {
    'folke/which-key.nvim',
    event = 'VimEnter',
    config = function()
      local wk = require('which-key')
      wk.setup()
      wk.add({
        { '<leader>c', group = '[C]ode' },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>r', group = '[R]ename' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk' },
        { '<leader>m', group = '[M]arkdown' },
      })
      wk.add({ { '<leader>h', group = 'Git [H]unk' } }, { mode = 'v' })
    end,
  },
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },
  {
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup({ n_lines = 500 })
      require('mini.surround').setup()
      local statusline = require('mini.statusline')
      statusline.setup({ use_icons = vim.g.have_nerd_font })
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        'bash',
        'bibtex',
        'c',
        'css',
        'c_sharp',
        'diff',
        'haskell',
        'html',
        'java',
        'javascript',
        'latex',
        'lua',
        'luadoc',
        'make',
        'markdown',
        'markdown_inline',
        'python',
        'query',
        'tsx',
        'typescript',
        'vim',
        'vimdoc',
      },
      auto_install = false,
      highlight = { enable = true, additional_vim_regex_highlighting = { 'ruby' } },
      indent = { enable = true, disable = { 'ruby' } },
    },
    config = function(_, opts)
      local ok_install, install = pcall(require, 'nvim-treesitter.install')
      if ok_install then
        install.ts_generate_args = { 'generate', '--abi', tostring(vim.treesitter.language_version) }
      end

      local ok, ts = pcall(require, 'nvim-treesitter.configs')
      if ok then
        ts.setup(opts)
      end
    end,
  },
}
