return {
  'nvim-tree/nvim-tree.lua',
  version = '*',
  lazy = false,
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },

  config = function()
    local api = require 'nvim-tree.api'
    local function opts(desc, bufnr)
      return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end
    local function my_on_attach(bufnr)
      -- default mappings
      api.config.mappings.default_on_attach(bufnr)
      vim.keymap.set('n', 'd', api.fs.trash, opts('Trash', bufnr))
      vim.keymap.set('n', 'D', api.fs.remove, opts('Delete', bufnr))
    end

    -- pass to setup along with your other options
    require('nvim-tree').setup {
      -- Keep the cursor on the name: a block cursor cuts the icons in half.
      hijack_cursor = true,
      ---
      view = {
        width = 25,
      },
      ---
      on_attach = my_on_attach,
      ---
      git = {
        enable = true,
        ignore = false,
      },
      ---
      renderer = {
        icons = {
          git_placement = 'right_align', -- like Xcode, and keeps the names lined up
          padding = { icon = '  ' }, -- icons are wider than one cell
          glyphs = {
            -- The Nerd Font folder closest to Xcode's.
            folder = {
              default = '\u{F4D3}',
              open = '\u{F4D3}',
              empty = '\u{F4D3}',
              empty_open = '\u{F4D3}',
              symlink = '\u{F4D3}',
              symlink_open = '\u{F4D3}',
            },
            git = {
              unstaged = '✗',
              staged = '✓',
              unmerged = '',
              renamed = '➜',
              untracked = '*',
              deleted = '',
              ignored = '◌',
            },
          },
        },
      },
    }

    -- Add custom key mappings
    -- Toggle NvimTree
    vim.keymap.set('n', '<leader>e', api.tree.toggle, opts 'Toggle NvimTree')
    -- Focus NvimTree
    vim.keymap.set('n', '<leader>ff', function()
      api.tree.toggle { path = '<args>', update_root = '<bang>', find_file = true, focus = true }
    end, opts 'Focus NvimTree')
    -- Close NvimTree
    vim.keymap.set('n', '<leader>fc', api.tree.close, opts 'Close NvimTree')
    -- Refresh NvimTree
    vim.keymap.set('n', '<leader>fr', api.tree.reload, opts 'Refresh NvimTree')
  end,
}
