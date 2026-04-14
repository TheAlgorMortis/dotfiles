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
      local preferred_java_homes = {
        '/usr/lib/jvm/java-21-openjdk-amd64',
        '/usr/lib/jvm/java-1.21.0-openjdk-amd64',
        '/usr/lib/jvm/java-17-openjdk-amd64',
        '/usr/lib/jvm/default-java',
      }
      local java_home = nil
      for _, candidate in ipairs(preferred_java_homes) do
        if vim.fn.executable(candidate .. '/bin/java') == 1 then
          java_home = candidate
          break
        end
      end
      if java_home then
        vim.env.JAVA_HOME = java_home
        if not (vim.env.PATH or ''):find(java_home .. '/bin', 1, true) then
          vim.env.PATH = java_home .. '/bin:' .. (vim.env.PATH or '')
        end
      end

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
          if client and (client.name == 'basedpyright' or client.name == 'pyright' or client.name == 'ts_ls' or client.name == 'jdtls' or client.name == 'omnisharp') then
            client.server_capabilities.semanticTokensProvider = nil
          end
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
      local has_new_lsp_api = vim.fn.has('nvim-0.11') == 1 and vim.lsp and vim.lsp.config and vim.lsp.enable
      local setup_server = function(name, config)
        if has_new_lsp_api then
          vim.lsp.config(name, config or {})
          vim.lsp.enable(name)
        else
          require('lspconfig')[name].setup(config or {})
        end
      end

      local servers = {
        clangd = {},
        omnisharp = {},
        pyright = {},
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

      local has_java, java = pcall(require, 'java')
      if has_java then
        java.setup({})
      end

      require('mason').setup()
      local lsp_to_package = {
        ts_ls = 'typescript-language-server',
        jsonls = 'json-lsp',
        html = 'html-lsp',
        cssls = 'css-lsp',
        lua_ls = 'lua-language-server',
        hls = 'haskell-language-server',
        eslint = 'eslint-lsp',
      }

      local ensure = {}
      for server_name, _ in pairs(servers) do
        table.insert(ensure, lsp_to_package[server_name] or server_name)
      end
      vim.list_extend(ensure, {
        'jdtls',
        'gdtoolkit',
        'stylua',
        'prettierd',
        'prettier',
        'csharpier',
        'google-java-format',
        'checkstyle',
        'eslint_d',
        'latexindent',
        'fourmolu',
        'ormolu',
        'stylish-haskell',
        'hlint',
      })

      local registry = require('mason-registry')
      local ensure_available = vim.tbl_filter(function(pkg)
        return registry.has_package(pkg)
      end, ensure)

      require('mason-tool-installer').setup({ ensure_installed = ensure_available })
      setup_server('gdscript', {
        capabilities = vim.tbl_deep_extend('force', {}, capabilities),
      })

      require('mason-lspconfig').setup({
        handlers = {
          function(server_name)
            local server = servers[server_name] or {}
            server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
            setup_server(server_name, server)
          end,
          jdtls = function()
            local util = require('lspconfig.util')
            local jdtls_config = {
              capabilities = vim.tbl_deep_extend('force', {}, capabilities),
              root_dir = util.root_pattern('pom.xml', 'build.gradle', 'build.gradle.kts', 'settings.gradle', 'settings.gradle.kts', '.git', 'mvnw', 'gradlew'),
            }
            if java_home then
              jdtls_config.cmd_env = {
                JAVA_HOME = java_home,
                PATH = java_home .. '/bin:' .. (vim.env.PATH or ''),
              }
            end
            setup_server('jdtls', jdtls_config)
          end,
        },
      })
    end,
  },
}
