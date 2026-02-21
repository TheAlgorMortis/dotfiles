return {
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require('lint')

      local function available_linters(ft)
        if ft == 'tex' or ft == 'plaintex' or ft == 'bib' then
          if vim.fn.executable('chktex') == 1 then
            return { 'chktex' }
          end
          return {}
        end

        if ft == 'haskell' or ft == 'lhaskell' then
          if vim.fn.executable('hlint') == 1 then
            return { 'hlint' }
          end
          return {}
        end

        return {}
      end

      local function lint_current_buffer()
        local linters = available_linters(vim.bo.filetype)
        if #linters > 0 then
          lint.try_lint(linters)
        end
      end

      local augroup = vim.api.nvim_create_augroup('nvim-lint', { clear = true })
      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = augroup,
        callback = lint_current_buffer,
      })

      vim.keymap.set('n', '<leader>ll', lint_current_buffer, { desc = '[L]int current file' })
    end,
  },
}
