return {
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require('lint')

      lint.linters.chktex.ignore_exitcode = true
      if lint.linters.chktex then
        local base_args = lint.linters.chktex.args or {}
        lint.linters.chktex.args = vim.list_extend(vim.deepcopy(base_args), { '-n', '1', '-n', '38' })
      end
      if lint.linters.checkstyle then
        local mason_checkstyle = vim.fn.stdpath('data') .. '/mason/bin/checkstyle'
        if vim.fn.executable(lint.linters.checkstyle.cmd) ~= 1 and vim.fn.executable(mason_checkstyle) == 1 then
          lint.linters.checkstyle.cmd = mason_checkstyle
        end
      end

      lint.linters_by_ft = {
        tex = { 'chktex' },
        plaintex = { 'chktex' },
        bib = { 'chktex' },
        haskell = { 'hlint' },
        lhaskell = { 'hlint' },
        java = { 'checkstyle' },
        gd = { 'gdlint' },
        gdscript = { 'gdlint' },
      }

      local function lint_current_buffer()
        local linters = lint.linters_by_ft[vim.bo.filetype] or {}
        linters = vim.tbl_filter(function(name)
          local linter = lint.linters[name]
          if not linter or not linter.cmd then
            return false
          end
          return vim.fn.executable(linter.cmd) == 1
        end, linters)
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
