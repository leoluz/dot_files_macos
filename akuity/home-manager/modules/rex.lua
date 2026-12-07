-- Rex configuration
-- Migrated from WezTerm: ~/.config/wezterm/wezterm.lua

-- wezterm.lua:118  cmd+s  SplitVertical
rex.bind("cmd+s", "pane.split", { direction = "down" })

-- wezterm.lua:119  cmd+shift+s  SplitHorizontal
rex.bind("shift+cmd+s", "pane.split", { direction = "right" })

-- wezterm.lua:137  cmd+z  TogglePaneZoomState
rex.bind("cmd+z", "pane.zoom")

-- wezterm.lua:161  cmd+w  CloseCurrentTab
rex.bind("cmd+w", "client.tab.close")

-- wezterm.lua:162  cmd+n  SpawnWindow
rex.bind("cmd+n", "client.window.new")
