local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    '--branch=stable',
    'https://github.com/folke/lazy.nvim.git',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup('plugins', {
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '>',
      config = 'w',
      event = 'e',
      ft = 'f',
      init = 'i',
      keys = 'k',
      plugin = 'p',
      runtime = 'r',
      require = 'q',
      source = 's',
      start = 'S',
      task = 't',
      lazy = 'l',
    },
  },
})
