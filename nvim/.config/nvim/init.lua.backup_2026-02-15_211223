-- Neovim init.lua (cleaned)
-- Keeps your existing features; consolidates and cleans colorscheme logic.

-- =========================
-- Core Options
-- =========================
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.textwidth = 80
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.autoindent = true
vim.opt.mouse = 'a'
vim.opt.showmode = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes'
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '󰇥', nbsp = '␣' } -- duck trail :)
vim.opt.inccommand = 'split'
vim.opt.cursorline = true
vim.opt.scrolloff = 10

-- Respect and scan modelines
vim.opt.modeline = true
vim.opt.modelines = 10

-- =========================
-- Keymaps
-- =========================
vim.opt.hlsearch = true
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Prev Diagnostic' })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Next Diagnostic' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Diagnostics Float' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Diagnostics List' })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Window left' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Window right' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Window down' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Window up' })

-- Highlight on yank
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- =========================
-- lazy.nvim bootstrap
-- =========================
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', 'https://github.com/folke/lazy.nvim.git', lazypath }
end
vim.opt.rtp:prepend(lazypath)

-- =========================
-- Plugins
-- =========================
require('lazy').setup({
  -- basics
  'tpope/vim-sleuth',
  { 'numToStr/Comment.nvim', opts = {} },
  { 'bfredl/nvim-ipy' },
  { 'puremourning/vimspector' },
  {
    'mcauley-penney/tidy.nvim',
    opts = {
      filetype_exclude = { 'markdown', 'diff' }, -- skip these filetypes
    },
  },
  -- ChatGPT in neovim
  {
    'jackMort/ChatGPT.nvim',
    event = 'VeryLazy',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope.nvim',
    },
    config = function()
      require('chatgpt').setup {
        api_key_cmd = 'echo $OPENAI_API_KEY', -- reads your API key from env
      }
    end,
  },
  -- pretty indents
  {
  'lukas-reineke/indent-blankline.nvim',
  main = 'ibl',
  opts = {
    indent = { char = '│', tab_char = '│' },
    scope = { enabled = true, show_start = true, show_end = true, highlight = { 'IblScope' } },
    exclude = {
      filetypes = { 'help', 'lazy', 'mason', 'NvimTree', 'Trouble', 'alpha', 'dashboard', 'terminal' },
      buftypes  = { 'terminal', 'nofile', 'quickfix', 'prompt' },
    },
  },
  config = function(_, opts)
    local hooks = require('ibl.hooks')
    hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
      -- Link scope highlight to an existing group so it adapts to colorscheme
      vim.api.nvim_set_hl(0, 'IblScope', { link = 'Function' })
    end)
    require('ibl').setup(opts)
  end,
},
  -- git
  {
    'lewis6991/gitsigns.nvim',
    opts = { signs = { add = { text = '+' }, change = { text = '~' }, delete = { text = '_' }, topdelete = { text = '‾' }, changedelete = { text = '~' } } },
  },
  { 'tpope/vim-fugitive', cmd = { 'G', 'Git', 'Gvdiffsplit', 'Gwrite' } },
  { 'sindrets/diffview.nvim', cmd = { 'DiffviewOpen', 'DiffviewFileHistory' } },

    -- (previously 'echasnovski/mini.pairs')

  -- transparency toggle
  {
    'xiyaowong/transparent.nvim',
    config = true,
    keys = { {
      '<leader>ut',
      function()
        require('transparent').toggle()
      end,
      desc = 'Toggle transparency',
    } },
  },

  -- color preview
  {
    'norcalli/nvim-colorizer.lua',
    event = 'BufReadPost',
    config = function()
      require('colorizer').setup()
    end,
  },

  -- trouble
  { 'folke/trouble.nvim', cmd = { 'Trouble' }, opts = {}, keys = { { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics' } } },

  -- which-key
  {
    'folke/which-key.nvim',
    event = 'VimEnter',
    config = function()
      require('which-key').setup()
      require('which-key').add {
        { '<leader>c', group = '[C]ode' },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>r', group = '[R]ename' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk' },
      }
      require('which-key').add({ { '<leader>h', group = 'Git [H]unk' } }, { mode = 'v' })
    end,
  },

  -- telescope
  {
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    branch = '0.1.x',
    dependencies = {
      'nvim-lua/plenary.nvim',
      {
        'nvim-telescope/telescope-fzf-native.nvim',
        build = 'make',
        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    config = function()
      local telescope = require 'telescope'
      telescope.setup { extensions = { ['ui-select'] = require('telescope.themes').get_dropdown() } }
      pcall(telescope.load_extension, 'fzf')
      pcall(telescope.load_extension, 'ui-select')
      local builtin = require 'telescope.builtin'
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files' })
      vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Find buffers' })
      vim.keymap.set('n', '<leader>/', function()
        builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false })
      end, { desc = 'Search in buffer' })
      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }
      end, { desc = 'Search Open Files' })
      vim.keymap.set('n', '<leader>sn', function()
        builtin.find_files { cwd = vim.fn.stdpath 'config' }
      end, { desc = 'Search Neovim files' })
    end,
  },

  -- LSP + Mason + Java bits
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      { 'williamboman/mason.nvim', config = true },
      'williamboman/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      'nvim-java/nvim-java',
      { 'j-hui/fidget.nvim', opts = {} },
      { 'folke/neodev.nvim', opts = {} },
      'hrsh7th/cmp-nvim-lsp',
    },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end
          local tb = require 'telescope.builtin'
          map('gd', tb.lsp_definitions, 'Goto Definition')
          map('gr', tb.lsp_references, 'Goto References')
          map('gI', tb.lsp_implementations, 'Goto Implementation')
          map('<leader>D', tb.lsp_type_definitions, 'Type Definition')
          map('<leader>ds', tb.lsp_document_symbols, 'Document Symbols')
          map('<leader>ws', tb.lsp_dynamic_workspace_symbols, 'Workspace Symbols')
          map('<leader>rn', vim.lsp.buf.rename, 'Rename')
          map('<leader>ca', vim.lsp.buf.code_action, 'Code Action')
          map('K', vim.lsp.buf.hover, 'Hover')
          map('gD', vim.lsp.buf.declaration, 'Goto Declaration')
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client.server_capabilities.documentHighlightProvider then
            local hl = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, { buffer = event.buf, group = hl, callback = vim.lsp.buf.document_highlight })
            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, { buffer = event.buf, group = hl, callback = vim.lsp.buf.clear_references })
            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
              callback = function(ev)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = ev.buf }
              end,
            })
          end
          if client and client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
            map('<leader>th', function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
            end, 'Toggle Inlay Hints')
          end
        end,
      })

      local capabilities = vim.tbl_deep_extend('force', vim.lsp.protocol.make_client_capabilities(), require('cmp_nvim_lsp').default_capabilities())

      -- EXTENDED servers to cover: Java, JS/TS/React, CSS, Python, HTML, Markdown
      local servers = {
        clangd = {},
        basedpyright = {}, -- Python
        lua_ls = { settings = { Lua = { completion = { callSnippet = 'Replace' } } } },
        html = {},
        cssls = {},
        ts_ls = {},
        eslint = {},
        marksman = {}, -- Markdown
      }

      -- Vimspector helpers
      vim.g.vimspector_enable_mappings = 'HUMAN'
      vim.cmd [[ command! -nargs=1 Valgrind execute '!valgrind --leak-check=full %' ]]
      local map = vim.api.nvim_set_keymap
      map('n', '<Leader>vl', ':VimspectorLaunch<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vs', ':VimspectorStop<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vr', ':VimspectorRestart<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vi', ':VimspectorInterrupt<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vc', ':VimspectorContinue<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vn', ':VimspectorSteOver<CR>', { noremap = true, silent = true })
      map('n', '<Leader>ve', ':VimspectorStepInto<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vE', ':VimspectorStepOut<CR>', { noremap = true, silent = true })

      require('mason').setup()
      local ensure = vim.tbl_keys(servers)
      -- Add formatters & extras to ensure installation
      vim.list_extend(ensure, { 'stylua', 'prettierd', 'prettier', 'ruff', 'google-java-format', 'eslint_d' })
      require('mason-tool-installer').setup { ensure_installed = ensure }

      require('mason-lspconfig').setup {
        handlers = {
          function(server_name)
            local server = servers[server_name] or {}
            server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
            require('lspconfig')[server_name].setup(server)
          end,
          jdtls = function()
            require('java').setup {}
            require('lspconfig').jdtls.setup {}
          end,
        },
      }
    end,
  },

  -- formatting
  {
    'stevearc/conform.nvim',
    lazy = false,
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format { async = true, lsp_fallback = true }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(buf)
        local disable = { c = true, cpp = true }
        return { timeout_ms = 500, lsp_fallback = not disable[vim.bo[buf].filetype] }
      end,
      -- EXTENDED per request
      formatters_by_ft = {
        lua = { 'stylua' },
        javascript = { 'prettierd', 'prettier' },
        javascriptreact = { 'prettierd', 'prettier' },
        typescript = { 'prettierd', 'prettier' },
        typescriptreact = { 'prettierd', 'prettier' },
        css = { 'prettierd', 'prettier' },
        html = { 'prettierd', 'prettier' },
        markdown = { 'prettierd', 'prettier' },
        python = { 'ruff_format' }, -- fast formatter via ruff
        java = { 'google_java_format' }, -- Javadoc-friendly style
        -- Makefile: no common formatter; rely on LSP fallback off
      },
    },
  },

  -- completion
  {
    'hrsh7th/nvim-cmp',
    event = 'InsertEnter',
    dependencies = {
      {
        'L3MON4D3/LuaSnip',
        build = (function()
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
      },
      'saadparwaiz1/cmp_luasnip',
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
    },
    config = function()
      local cmp = require 'cmp'
      local luasnip = require 'luasnip'
      luasnip.config.setup {}
      cmp.setup {
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        completion = { completeopt = 'menu,menuone,noinsert' },
        mapping = cmp.mapping.preset.insert {
          ['<C-n>'] = cmp.mapping.select_next_item(),
          ['<C-p>'] = cmp.mapping.select_prev_item(),
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-y>'] = cmp.mapping.confirm { select = true },
          ['<C-Space>'] = cmp.mapping.complete {},
          ['<C-l>'] = cmp.mapping(function()
            if luasnip.expand_or_locally_jumpable() then
              luasnip.expand_or_jump()
            end
          end, { 'i', 's' }),
          ['<C-h>'] = cmp.mapping(function()
            if luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            end
          end, { 'i', 's' }),
        },
        sources = { { name = 'nvim_lsp' }, { name = 'luasnip' }, { name = 'path' } },
      }
    end,
  },

  -- todo comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  -- mini.nvim suite
  {
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()
      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        'bash',
        'c',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'vim',
        'vimdoc',
        -- added:
        'javascript',
        'typescript',
        'tsx',
        'css',
        'python',
        'java',
        'make',
      },
      auto_install = true,
      highlight = { enable = true, additional_vim_regex_highlighting = { 'ruby' } },
      indent = { enable = true, disable = { 'ruby' } },
    },
    config = function(_, opts)
      require('nvim-treesitter.install').prefer_git = true
      require('nvim-treesitter.configs').setup(opts)
    end,
  },

  -- /** */ doc generators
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
        desc = 'Neogen: /** */ doc',
      },
    },
  },
  {
    'kkoomen/vim-doge',
    build = ':call doge#install()',
    init = function()
      -- Prefer Javadoc for Java, JSDoc for JS/TS/React
      vim.g.doge_doc_standard_java = 'javadoc'
      vim.g.doge_doc_standard_javascript = 'jsdoc'
      vim.g.doge_doc_standard_typescript = 'tsdoc'
    end,
    keys = {
      { '<leader>cj', '<Plug>(doge-generate)', mode = { 'n', 'x' }, desc = 'DoGe: Generate doc /** */' },
    },
  },

  -- Better comment strings inside JSX/TSX (works with Comment.nvim)
  {
    'JoosepAlviste/nvim-ts-context-commentstring',
    event = 'VeryLazy',
    config = function()
      require('ts_context_commentstring').setup {}
      -- Patch Comment.nvim to pick correct // vs /* */ in React files
      local ok, comment = pcall(require, 'Comment')
      if ok then
        comment.setup {
          pre_hook = function(ctx)
            local U = require 'Comment.utils'
            local type = ctx.ctype == U.ctype.line and '__default' or '__multiline'
            return require('ts_context_commentstring.internal').calculate_commentstring { key = type }
          end,
        }
      end
    end,
  },
}, {
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

-- Simpl filetype
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, { pattern = { '*.simpl' }, command = 'setfiletype simpl' })

-- =========================
-- Color Palette & Highlights (centralized)
-- =========================
local Palette = {
  bg = 'NONE',
  fg = '#ff4ff9',
  dim = '#00dddd',
  comment = '#FF4ff9',
  string = '#4fff00',
  number = '#FF9900',
  boolean = '#7FE7C7',
  keyword = '#FF9900',
  func = '#ffff00',
  type = '#ffff00',
  special = '#00aa00',
  cursorl = '#000077',
  visual = '#00dddd',
  border = '#00aa00',
  pmenu = '#000000',
}

local function apply_palette(C)
  local H = function(g, v)
    vim.api.nvim_set_hl(0, g, v)
  end
  -- UI
  H('Normal', { fg = C.fg, bg = C.bg })
  H('NormalFloat', { fg = C.fg, bg = C.pmenu })
  H('FloatBorder', { fg = C.border, bg = C.pmenu })
  H('SignColumn', { bg = C.bg })
  H('LineNr', { fg = C.border, bg = C.bg })
  H('CursorLine', { bg = C.cursorl })
  H('CursorLineNr', { fg = C.keyword, bold = true })
  H('Visual', { bg = C.visual })
  H('VertSplit', { fg = C.border, bg = C.bg })
  H('WinSeparator', { fg = C.border })
  H('Search', { fg = C.bg, bg = C.keyword, bold = true })
  H('IncSearch', { fg = C.bg, bg = C.number, bold = true })
  H('StatusLine', { fg = C.fg, bg = '#1b1b20' })
  H('StatusLineNC', { fg = C.dim, bg = '#141419' })
  H('Pmenu', { fg = C.fg, bg = C.pmenu })
  H('PmenuSel', { fg = C.bg, bg = C.func, bold = true })
  H('PmenuSbar', { bg = C.border })
  H('PmenuThumb', { bg = C.dim })

  -- Classic
  H('Comment', { fg = C.comment, italic = false })
  H('String', { fg = C.string })
  H('Character', { fg = C.string })
  H('Number', { fg = C.number })
  H('Boolean', { fg = C.boolean })
  H('Float', { fg = C.number })
  H('Identifier', { fg = C.func })
  H('Function', { fg = C.func })
  H('Statement', { fg = C.keyword })
  H('Conditional', { fg = C.keyword })
  H('Repeat', { fg = C.keyword })
  H('Label', { fg = C.keyword })
  H('Operator', { fg = C.keyword })
  H('Keyword', { fg = C.keyword })
  H('PreProc', { fg = C.keyword })
  H('Include', { fg = C.keyword })
  H('Define', { fg = C.keyword })
  H('Type', { fg = C.type })
  H('StorageClass', { fg = C.type })
  H('Structure', { fg = C.type })
  H('Typedef', { fg = C.type })
  H('Special', { fg = C.special })

  -- Treesitter links
  local function link(a, b)
    pcall(vim.api.nvim_set_hl, 0, a, { link = b })
  end
  link('@comment', 'Comment')
  link('@string', 'String')
  link('@character', 'Character')
  link('@number', 'Number')
  link('@boolean', 'Boolean')
  link('@float', 'Float')
  link('@variable', 'Identifier')
  link('@variable.builtin', 'Special')
  link('@constant', 'Constant')
  link('@constant.builtin', 'Number')
  link('@function', 'Function')
  link('@function.call', 'Function')
  link('@function.builtin', 'Special')
  link('@constructor', 'Type')
  link('@keyword', 'Keyword')
  link('@type', 'Type')
  link('@type.builtin', 'Type')
  link('@field', 'Identifier')
  link('@property', 'Identifier')
  link('@operator', 'Operator')
  vim.api.nvim_set_hl(0, '@punctuation', { fg = C.dim })

  -- Diagnostics
  H('DiagnosticError', { fg = '#FF4D4D' })
  H('DiagnosticWarn', { fg = C.keyword })
  H('DiagnosticInfo', { fg = C.type })
  H('DiagnosticHint', { fg = C.func })
  H('DiagnosticUnderlineError', { sp = '#FF4D4D', undercurl = true })
  H('DiagnosticUnderlineWarn', { sp = C.keyword, undercurl = true })
  H('DiagnosticUnderlineInfo', { sp = C.type, undercurl = true })
  H('DiagnosticUnderlineHint', { sp = C.func, undercurl = true })

  -- GitSigns
  H('GitSignsAdd', { fg = C.string })
  H('GitSignsChange', { fg = C.keyword })
  H('GitSignsDelete', { fg = C.special })
end

local function apply_colors()
  -- If the plugin is present, set its scheme (palette overrides still apply)
  pcall(vim.cmd, 'colorscheme vividchalk')
  apply_palette(Palette)
end

-- Apply now and whenever colorscheme changes (or lazy finishes)
apply_colors()
vim.api.nvim_create_autocmd('ColorScheme', {
  callback = function()
    vim.defer_fn(apply_colors, 0)
  end,
})
vim.api.nvim_create_autocmd('User', { pattern = 'LazyDone', callback = apply_colors })

-- Respect transparency toggle by clearing some backgrounds when a scheme loads
vim.api.nvim_create_autocmd('ColorScheme', {
  pattern = '*',
  callback = function()
    vim.api.nvim_set_hl(0, 'Normal', { bg = 'NONE' })
    vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'NONE' })
    vim.api.nvim_set_hl(0, 'SignColumn', { bg = 'NONE' })
    vim.api.nvim_set_hl(0, 'LineNr', { bg = 'NONE' })
  end,
})

-- Make capslock take us to normal mode

-- Filetype modeline
-- vim: ts=2 sts=2 sw=2 et
