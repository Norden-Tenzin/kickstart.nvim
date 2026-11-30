return {
  'chrisgrieser/nvim-origami',
  event = 'VeryLazy',
  opts = {
    useLspFoldsWithTreesitterFallback = { enabled = true },
    pauseFoldsOnSearch = true,
    foldtext = {
      enabled = true,
      padding = { width = 3 },
      lineCount = {
        template = '%d lines', -- `%d` is replaced with the number of folded lines
        hlgroup = 'Comment',
      },
      diagnosticsCount = true, -- uses hlgroups and icons from `vim.diagnostic.config().signs`
      gitsignsCount = true, -- requires `gitsigns.nvim`
      disableOnFt = { 'snacks_picker_input' }, ---@type string[]
    },
    autoFold = {
      enabled = false,
      kinds = { 'comment', 'imports' }, ---@type lsp.FoldingRangeKind[]
    },
    foldKeymaps = {
      setup = false, -- modifies `h`, `l`, `^`, and `$`
      closeOnlyOnFirstColumn = false, -- `h` and `^` only close in the 1st column
      scrollLeftOnCaret = false, -- `^` should scroll left (basically mapped to `0^`)
    },
  },

  -- recommended: disable vim's auto-folding
  init = function()
    vim.opt.foldmethod = 'manual'
    vim.opt.foldlevel = 99
    vim.opt.foldlevelstart = 99
  end,
}
