return {
  'projekt0n/github-nvim-theme',
  lazy = false,
  priority = 1000,
  config = function()
    require('github-theme').setup {
      options = {
        transparent = true,
        terminal_colors = true,
      },
      specs = {
        -- As with palettes, the values defined under `all` will be applied to every style.
        all = {
          syntax = {
            -- does this do anything ?
            builtin0 = '#D9BAFF',
            builtin1 = '#D9BAFF',
            builtin2 = '#D9BAFF',
            const = '#D9BAFF',
            -- regex = '#D9BAFF',
            --
            field = '#4DB0CB',
            indent = '#D9BAFF',
            keyword = '#FF79B3',
            type = '#D9BAFF',
            comment = '#84B360',
            number = '#D9C97D',
            string = '#fe816f',
            conditional = '#FF79B3',
            func = '#77C2B3',
            operator = '#FFFFFF',
            preproc = '#FFFFFF',
            statement = '#84B360',
            variable = '#FFFFFF',
            bracket = '#FFFFFF',
            dep = '#FFFFFF',
          },
        },
      },
      -- SPECS?
      -- bracket       Brackets and Punctuation *
      -- builtin0      Builtin variable *
      -- builtin1      Builtin type *
      -- builtin2      Builtin const *
      -- comment       Comment *
      -- conditional   Conditional and loop *
      -- const         Constants, imports and booleans *
      -- dep           Deprecated *
      -- field         Field *
      -- func          Functions and Titles *
      -- ident         Identifiers *
      -- keyword       Keywords *
      -- number        Numbers *
      -- operator      Operators *
      -- preproc       PreProc *
      -- regex         Regex *
      -- statement     Statements *
      -- string        Strings *
      -- type          Types *
      -- variable      Variables *
      groups = {},
      -- GROUPS?
      -- fg      |highlight-guifg|   The color value of the foreground of the highlight
      --                             group
      -- bg      |highlight-guibg|   The color value of the background of the highlight
      --                             group
      -- sp      |highlight-guisp|   The color for underlines and undercurls
      -- blend   |highlight-blend|   Override the blend level for a highlight group within
      --                             the popupmenu or floating windows.
      -- style   |highlight-gui|     The style of the highlight group. Ex italic, bold, etc
      -- link    |highlight-link|    Link one highlight-group to another
      module = {},
    }
    vim.cmd 'colorscheme github_dark'
  end,
}
