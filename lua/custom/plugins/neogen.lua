return {
  'danymat/neogen',
  config = true,
  version = '*',
  keys = {
    {
      '<Leader>nf',
      function()
        require('neogen').generate()
      end,
      desc = 'Generate function doc (Neogen)',
      mode = 'n', -- normal mode only
    },
  },
}
