return {
  {
    dir = vim.fn.stdpath('config') .. '/lua/algorchalk',
    name = 'algorchalk',
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme('algorchalk')
    end,
  },
}
