-- Ported from ~/.config/ghostty/config
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- Theme: cendre (from ~/.config/ghostty/themes) ------------------------------
local function cendre(bg, black, sel_bg)
  return {
    background = bg,
    foreground = '#e6d5c2',
    cursor_bg = '#ea9875',
    cursor_border = '#ea9875',
    cursor_fg = bg,
    selection_bg = sel_bg,
    selection_fg = '#e6d5c2',
    ansi = { black, '#d1766e', '#99af6b', '#fcba81', '#58bdff', '#9480ba', '#4e89a2', '#a09384' },
    brights = { '#73665b', '#d25780', '#43b16a', '#f4a21c', '#8bcfff', '#a692cd', '#20c9cb', '#e6d5c2' },
  }
end

config.color_schemes = {
  ['cendre'] = cendre('#171311', '#201b19', '#2f1e17'),
  ['cendre-medium'] = cendre('#1d1917', '#26211f', '#36241d'),
  ['cendre-soft'] = cendre('#231f1d', '#2d2725', '#3d2b23'),
}
config.color_scheme = 'cendre'

-- Font -----------------------------------------------------------------------
config.font = wezterm.font('Iosevka Slab', { stretch = 'Expanded' })
config.font_size = 16
config.harfbuzz_features = { 'calt', 'liga', 'ss01' }
config.line_height = 1.4 -- adjust-cell-height = 40%

-- Window ---------------------------------------------------------------------
config.window_padding = { left = 1, right = 1, top = 1, bottom = 1 }
config.window_background_opacity = 0.88 -- ignored while config.background is set

-- Background: starfield, colour-graded toward cendre, with a dim overlay so text stays readable
config.background = {
  {
    source = { File = wezterm.config_dir .. '/backgrounds/stars.jpg' },
    width = 'Cover',
    height = 'Cover',
    horizontal_align = 'Center',
    vertical_align = 'Middle',
  },
  {
    source = { Color = '#171311' },
    width = '100%',
    height = '100%',
    opacity = 0.3,
  },
}
config.macos_window_background_blur = 25
config.inactive_pane_hsb = { brightness = 0.55 } -- unfocused-split-opacity
config.colors = {
  split = '#73665b',                             -- split-divider-color
  tab_bar = { background = 'rgba(0,0,0,0)' }, -- transparent: background image shows through
}
config.window_close_confirmation = 'NeverPrompt' -- confirm-close-surface = false
config.hide_tab_bar_if_only_one_tab = true       -- Ghostty-like: no tab bar for a single tab
config.adjust_window_size_when_changing_font_size = false

-- Tab bar: flat bar matching the theme, tabs drawn as rounded pills ----------
config.use_fancy_tab_bar = false
config.tab_max_width = 32
config.show_new_tab_button_in_tab_bar = false

local tab_colors = {
  bar = 'rgba(0,0,0,0)', -- transparent, matches colors.tab_bar.background
  active = { bg = '#ea9875', fg = '#171311' },
  hover = { bg = '#36241d', fg = '#e6d5c2' },
  inactive = { bg = '#26211f', fg = '#a09384' },
}
local LEFT = wezterm.nerdfonts.ple_left_half_circle_thick
local RIGHT = wezterm.nerdfonts.ple_right_half_circle_thick

wezterm.on('format-tab-title', function(tab, _, _, _, hover, max_width)
  local title = tab.tab_title
  if not title or #title == 0 then
    title = tab.active_pane.title
  end
  local label = (tab.tab_index + 1) .. ' ' .. title
  label = wezterm.truncate_right(label, max_width - 3)

  local c = tab.is_active and tab_colors.active
    or hover and tab_colors.hover
    or tab_colors.inactive

  return {
    { Background = { Color = tab_colors.bar } },
    { Foreground = { Color = c.bg } },
    { Text = LEFT },
    { Background = { Color = c.bg } },
    { Foreground = { Color = c.fg } },
    { Attribute = { Intensity = tab.is_active and 'Bold' or 'Normal' } },
    { Text = label },
    { Background = { Color = tab_colors.bar } },
    { Foreground = { Color = c.bg } },
    { Text = RIGHT .. ' ' },
  }
end)

-- Rendering ------------------------------------------------------------------
config.max_fps = 120
config.animation_fps = 120

-- Mouse ----------------------------------------------------------------------
config.hide_mouse_cursor_when_typing = true

-- macOS: left Option acts as Alt/Meta (Neovim <M-...>), right Option composes
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- Keys -----------------------------------------------------------------------
-- leader = ctrl+s (WezTerm also auto-reloads on save)
config.leader = { key = 's', mods = 'CTRL', timeout_milliseconds = 1000 }
config.keys = {
  { key = 'r', mods = 'LEADER', action = act.ReloadConfiguration },
  { key = 'i', mods = 'LEADER', action = act.ShowDebugOverlay }, -- inspector

  -- splitting
  { key = '\\', mods = 'LEADER', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = '-', mods = 'LEADER', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },

  -- split nav
  { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },

  -- press ctrl+s twice to send a literal ctrl+s to the program
  { key = 's', mods = 'LEADER|CTRL', action = act.SendKey { key = 's', mods = 'CTRL' } },
}

return config
