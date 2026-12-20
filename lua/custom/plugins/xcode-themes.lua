return {
  'Norden-Tenzin/xcode-themes.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('xcode-themes').setup { transparent = true, cursor = 'xcode' }
    vim.cmd.colorscheme 'xcode-default-dark'
  end,
}
