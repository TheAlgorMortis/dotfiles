return {
  {
    'stevearc/conform.nvim',
    lazy = false,
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format({ async = true, lsp_fallback = true })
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
      formatters = {
        ['google-java-format'] = {
          prepend_args = { '--skip-javadoc-formatting' },
        },
      },
      formatters_by_ft = {
        lua = { 'stylua' },
        javascript = { 'prettierd', 'prettier' },
        javascriptreact = { 'prettierd', 'prettier' },
        typescript = { 'prettierd', 'prettier' },
        typescriptreact = { 'prettierd', 'prettier' },
        css = { 'prettierd', 'prettier' },
        html = { 'prettierd', 'prettier' },
        markdown = { 'prettierd', 'prettier' },
        json = { 'prettierd', 'prettier' },
        jsonc = { 'prettierd', 'prettier' },
        python = { 'ruff_format' },
        cs = { 'csharpier' },
        java = { 'google-java-format' },
        tex = { 'latexindent' },
        plaintex = { 'latexindent' },
        gd = { 'gdformat' },
        gdscript = { 'gdformat' },
        haskell = { 'fourmolu', 'ormolu', 'stylish_haskell', stop_after_first = true },
      },
    },
  },
}
