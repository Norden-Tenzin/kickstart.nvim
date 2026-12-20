return {
  'nvim-tree/nvim-web-devicons',
  lazy = false,
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
  config = function()
    local devicons = require 'nvim-web-devicons'

    -- Icons in the U+E700 range are drawn smaller than the rest, so use a bigger version, or
    -- the document icon.
    local bigger = {
      GitIgnore = '\u{F02A2}',
      GitAttributes = '\u{F02A2}',
      GitConfig = '\u{F02A2}',
      GitModules = '\u{F02A2}',
      Html = '\u{F031D}',
      Sh = '\u{F018D}',
      Bash = '\u{F018D}',
      Zsh = '\u{F018D}',
    }
    local function resized(icons, listed)
      local result = {}
      for key, icon in pairs(icons) do
        local code = vim.fn.char2nr(icon.icon)
        if code >= 0xE700 and code <= 0xE8FF then
          result[key] = vim.tbl_extend('force', icon, { icon = bigger[icon.name] or '\u{F0F6}' })
        end
      end
      return vim.tbl_extend('force', result, listed)
    end

    devicons.setup {
      -- your personnal icons can go here (to override)
      -- you can specify color or cterm_color instead of specifying both of them
      -- DevIcon will be appended to `name`
      -- override = {
      --   zsh = {
      --     icon = "",
      --     color = "#428850",
      --     cterm_color = "65",
      --     name = "Zsh"
      --   }
      -- };
      -- globally enable different highlight colors per icon (default to true)
      -- if set to false all icons will have the default icon's color
      color_icons = true,
      -- globally enable default icons (default to true)
      -- will get overriden by `get_icons` option
      default = true,
      -- globally enable "strict" selection of icons - icon will be looked up in
      -- different tables, first by filename, and if not found by extension; this
      -- prevents cases when file doesn't have any extension but still gets some icon
      -- because its name happened to match some extension (default to false)
      strict = true,
      -- Xcode's colors.
      override = { default_icon = { icon = '\u{F0F6}', color = '#8A8A8E', name = 'Default' } },
      override_by_filename = resized(devicons.get_icons_by_filename(), {
        ['readme.md'] = { icon = '\u{F0F6}', color = '#8A8A8E', name = 'ReadmeMd' },
        ['license'] = { icon = '\u{F0F6}', color = '#8A8A8E', name = 'License' },
      }),
      override_by_extension = resized(devicons.get_icons_by_extension(), {
        swift = { icon = '\u{E699}', color = '#F8833C', name = 'Swift' },
        json = { icon = '\u{E60B}', color = '#8A8A8E', name = 'Json' },
        plist = { icon = '\u{F04EB}', color = '#8A8A8E', name = 'Plist' },
        md = { icon = '\u{F0F6}', color = '#8A8A8E', name = 'Md' },
        txt = { icon = '\u{F0F6}', color = '#8A8A8E', name = 'Txt' },
        png = { icon = '\u{F02E9}', color = '#0A84FF', name = 'Png' },
        jpg = { icon = '\u{F02E9}', color = '#0A84FF', name = 'Jpg' },
      }),
    }
  end,
}
