local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- Basics
--config.default_prog = nil
--config.set_environment_variables = {
  --ZDOTDIR = os.getenv 'HOME' .. '/.config/zsh',
--}
-- Exit behavior
config.skip_close_confirmation_for_processes_named = {
  'bash', 'sh', 'zsh', 'tmux', 'fish', 'nu',
}

-- Window
config.initial_cols = 140
config.initial_rows = 38
config.window_decorations = 'RESIZE'
config.macos_window_background_blur = 28
config.window_padding = { left = 2, right = 2, top = 2, bottom = 2 }

-- Font & looks
config.font = wezterm.font 'JetBrainsMono Nerd Font'
config.font_size = 14.5
config.line_height = 1.05
config.color_scheme = 'Tokyo Night'
config.warn_about_missing_glyphs = false
config.hide_tab_bar_if_only_one_tab = true
config.native_macos_fullscreen_mode = true

-- Tab bar
config.colors = {
  tab_bar = {
    background = '#1a1b26',
    active_tab = {
      bg_color = '#7aa2f7',
      fg_color = '#c0caf5',
      intensity = 'Bold',
    },
    inactive_tab = {
      bg_color = '#24283b',
      fg_color = '#565f89',
    },
    inactive_tab_hover = {
      bg_color = '#292e42',
      fg_color = '#9ece6a',
    },
  },
}

return config
