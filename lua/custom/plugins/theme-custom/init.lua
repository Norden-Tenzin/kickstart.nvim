return {
  'rktjmp/lush.nvim', -- Lush dependency
  name = 'xcode-theme', -- Optional: name for grouping
  lazy = false, -- Load on startup
  priority = 1000, -- Ensure it runs before other plugins

  config = function()
    local lush = require 'lush'
    local theme = require 'custom.plugins.theme-custom.xcode-theme.lua.lush_theme.xcode-theme' -- path to your theme module
    lush(theme)
  end,
}
