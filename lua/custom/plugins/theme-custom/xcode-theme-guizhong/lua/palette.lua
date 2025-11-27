-- EMERALDSPARROW.NVIM by Alyx Shang.
-- Licensed under the FSL v1.

-- Defining the
-- function to obtain the
-- colorscheme's
-- color palette
-- and making it possible
-- to define a transparency
-- parameter.
function palette(transparentSetting)
  local palette = {
    bg = '#23353E',
    fg = '#FFFFFF',
    fg2 = '#FFFFFF',
    fg3 = '#FFFFFF',
    fg4 = '#FFFFFF',
    bg2 = '#23353E',
    bg3 = '#FFFFFF',
    bg4 = '#FFFFFF',
    keywordColor = '#FF79B3',
    builtinColor = '#D9BAFF',
    constColor = '#D9BAFF',
    commentColor = '#84B360',
    funcColor = '#77C2B3',
    strColor = '#fe816f',
    typeColor = '#D9BAFF',
    varColor = '#FFFFFF',
    warningColor = '#BDDF9D',
    warning2Color = '#BDDF9D',
    transparent = transparentSetting,
  }

  -- Returning the palette.
  return {
    palette = palette,
  }
end

-- Exporting the function
-- for obtaining the
-- theme's color palette.
return {
  palette = palette,
}

-- field = '#4DB0CB',
-- indent = '#D9BAFF',
-- number = '#D9C97D',
-- conditional = '#FF79B3',
-- operator = '#FFFFFF',
-- preproc = '#FFFFFF',
-- statement = '#84B360',
-- bracket = '#FFFFFF',
-- dep = '#FFFFFF',
