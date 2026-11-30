return {
  'danymat/neogen',
  dependencies = 'nvim-treesitter/nvim-treesitter', -- Add this!
  version = '*',
  opts = {
    snippet_engine = 'luasnip', -- or 'neovim'
    languages = {
      javascript = { template = { annotation_convention = 'jsdoc' } },
      typescript = { template = { annotation_convention = 'tsdoc' } },
      javascriptreact = { template = { annotation_convention = 'jsdoc' } },
      typescriptreact = { template = { annotation_convention = 'tsdoc' } },
      python = { template = { annotation_convention = 'google_docstrings' } },
      rust = { template = { annotation_convention = 'rustdoc' } },
    },
  },
  keys = {
    {
      '<Leader>nf',
      function()
        require('neogen').generate { type = 'func' }
      end,
      desc = 'Generate function doc (Neogen)',
      mode = 'n',
    },
  },
}
