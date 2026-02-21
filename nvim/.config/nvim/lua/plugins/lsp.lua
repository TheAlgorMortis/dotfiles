return {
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
      'b0o/schemastore.nvim',
    },
    config = function()
      vim.diagnostic.config({
        underline = true,
        update_in_insert = true,
        severity_sort = true,
        virtual_text = {
          spacing = 2,
          source = 'if_many',
          prefix = '●',
        },
        float = {
          border = 'rounded',
          source = 'if_many',
        },
      })

      local diagnostic_signs = {
        Error = 'E',
        Warn = 'W',
        Info = 'I',
        Hint = 'H',
      }
      for kind, text in pairs(diagnostic_signs) do
        local name = 'DiagnosticSign' .. kind
        vim.fn.sign_define(name, { text = text .. ' ', texthl = name, numhl = '' })
      end

      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('nvim-lsp-attach', { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          local tb = require('telescope.builtin')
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
            local hl = vim.api.nvim_create_augroup('nvim-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, { buffer = event.buf, group = hl, callback = vim.lsp.buf.document_highlight })
            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, { buffer = event.buf, group = hl, callback = vim.lsp.buf.clear_references })
            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('nvim-lsp-detach', { clear = true }),
              callback = function(ev)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds({ group = 'nvim-lsp-highlight', buffer = ev.buf })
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

      local servers = {
        clangd = {},
        basedpyright = {},
        lua_ls = { settings = { Lua = { completion = { callSnippet = 'Replace' } } } },
        html = {},
        cssls = {},
        ts_ls = {},
        eslint = {},
        marksman = {},
        texlab = {},
        hls = {},
        jsonls = {
          settings = {
            json = {
              validate = { enable = true },
              schemas = require('schemastore').json.schemas(),
            },
          },
        },
      }

      vim.g.vimspector_enable_mappings = 'HUMAN'
      vim.cmd([[ command! -nargs=1 Valgrind execute '!valgrind --leak-check=full %' ]])
      local map = vim.api.nvim_set_keymap
      map('n', '<Leader>vl', ':VimspectorLaunch<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vs', ':VimspectorStop<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vr', ':VimspectorRestart<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vi', ':VimspectorInterrupt<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vc', ':VimspectorContinue<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vn', ':VimspectorStepOver<CR>', { noremap = true, silent = true })
      map('n', '<Leader>ve', ':VimspectorStepInto<CR>', { noremap = true, silent = true })
      map('n', '<Leader>vE', ':VimspectorStepOut<CR>', { noremap = true, silent = true })

      require('mason').setup()
      local ensure = vim.tbl_keys(servers)
      vim.list_extend(ensure, {
        'stylua',
        'prettierd',
        'prettier',
        'ruff',
        'google-java-format',
        'eslint_d',
        'latexindent',
      })

      local registry = require('mason-registry')
      local ensure_available = vim.tbl_filter(function(pkg)
        return registry.has_package(pkg)
      end, ensure)

      require('mason-tool-installer').setup({ ensure_installed = ensure_available })

      require('mason-lspconfig').setup({
        handlers = {
          function(server_name)
            local server = servers[server_name] or {}
            server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
            require('lspconfig')[server_name].setup(server)
          end,
          jdtls = function()
            require('java').setup({})
            require('lspconfig').jdtls.setup({})
          end,
        },
      })
    end,
  },
}
