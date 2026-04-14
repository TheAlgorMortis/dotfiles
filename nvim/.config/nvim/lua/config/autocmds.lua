vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight yanked text',
  group = vim.api.nvim_create_augroup('nvim-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  pattern = { '*.simpl' },
  command = 'setfiletype simpl',
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'cs', 'java' },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

local external_change_group = vim.api.nvim_create_augroup('nvim-external-change', { clear = true })

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'CursorHold', 'CursorHoldI', 'TermClose' }, {
  desc = 'Check whether a file changed on disk',
  group = external_change_group,
  callback = function(args)
    local bufnr = args.buf

    if not vim.api.nvim_buf_is_valid(bufnr) or not vim.api.nvim_buf_is_loaded(bufnr) then
      return
    end

    if vim.bo[bufnr].buftype ~= '' or not vim.bo[bufnr].modifiable then
      return
    end

    if vim.fn.mode() == 'c' then
      return
    end

    vim.cmd('checktime ' .. bufnr)
  end,
})

vim.api.nvim_create_autocmd('FileChangedShellPost', {
  desc = 'Explain what happened after an external file change',
  group = external_change_group,
  callback = function(args)
    local title = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ':t')
    local message

    if vim.bo[args.buf].modified then
      message = 'File changed on disk. Buffer has unsaved changes, so it was not reloaded.'
    else
      message = 'File changed on disk and was reloaded.'
    end

    vim.notify(message, vim.log.levels.INFO, { title = title })
  end,
})
