-- Full reference: https://www.superlogical.com/rex/docs/reference/mac-actions.md
-- Check after editing: `rex config check` and `rex keymap`

-------------------------------------------------------------------------------
-- Active bindings
-------------------------------------------------------------------------------

-- wezterm.lua:118  cmd+s  SplitVertical
rex.bind("cmd+s", "pane.split", { direction = "down" })

-- wezterm.lua:119  cmd+shift+s  SplitHorizontal
-- (overrides default shift+cmd+s = client.tab_style.toggle)
rex.bind("shift+cmd+s", "pane.split", { direction = "right" })

-- wezterm.lua:137  cmd+z  TogglePaneZoomState
rex.bind("cmd+z", "pane.zoom")

-- wezterm.lua:161  cmd+w  CloseCurrentTab
-- (overrides default cmd+w = client.close)
rex.bind("cmd+w", "client.tab.close")

-- Cycle through sessions (no default keys)
rex.bind("ctrl+cmd+]", "session.next")
rex.bind("ctrl+cmd+[", "session.previous")

-- Rename session
rex.bind("cmd+shift+i", "session.rename")

-- Rename tab
rex.bind("cmd+i", "client.tab.rename")


-- Window ---------------------------------------------------------------------

-- Open a new window
-- rex.bind("shift+cmd+n", "client.window.new")

-- Close the window
-- rex.bind("shift+cmd+w", "client.window.close")

-- Toggle full screen
-- rex.bind("ctrl+cmd+f", "client.window.fullscreen.toggle")

-- Close focused pane, else tab, else window (overridden above)
-- rex.bind("cmd+w", "client.close")

-- App ------------------------------------------------------------------------

-- Command palette
-- rex.bind("shift+cmd+p", "client.palette.toggle")

-- Open settings
-- rex.bind("cmd+,", "client.settings")

-- Diagnostics / logs
-- rex.bind("shift+cmd+,", "client.diagnostics")

-- Open the onboarding session (no default keys)
-- rex.bind("<your-key-binding>", "client.onboarding")

-- Grant macOS permissions (no default keys)
-- rex.bind("<your-key-binding>", "client.permissions")

-- Show/hide Rex (no default keys)
-- rex.bind("<your-key-binding>", "client.visibility.toggle")

-- Drop-down quick terminal (no default keys)
-- rex.bind("<your-key-binding>", "client.quick_terminal.toggle")

-- Copy version info (no default keys)
-- rex.bind("<your-key-binding>", "client.version.copy")

-- Copy debug info (no default keys)
-- rex.bind("<your-key-binding>", "client.debug.copy")

-- Pair a device via QR code (no default keys)
-- rex.bind("<your-key-binding>", "client.pair_device")

-- Install pending update
-- rex.bind("shift+cmd+u", "client.update.accept")

-- Relaunch into update when idle
-- rex.bind("alt+shift+cmd+u", "client.update.accept_when_idle")

-- Check for updates (no default keys)
-- rex.bind("<your-key-binding>", "client.update.check")

-- Report update status (no default keys)
-- rex.bind("<your-key-binding>", "client.update.status")

-- Install update and relaunch (no default keys)
-- rex.bind("<your-key-binding>", "client.update.install")

-- Set update automation (no default keys)
-- rex.bind("<your-key-binding>", "client.update.set_automation", { level = "<level>" })

-- Set update channel (no default keys)
-- rex.bind("<your-key-binding>", "client.update.set_channel", { channel = "<channel>" })

-- Dismiss notice banner
-- rex.bind("shift+cmd+.", "client.notice.dismiss")

-- Change a shortcut in the UI (no default keys)
-- rex.bind("<your-key-binding>", "client.shortcuts.edit")

-- Install Rex for agents (no default keys)
-- rex.bind("<your-key-binding>", "client.agents.setup")

-- Restart the Rex server (no default keys)
-- rex.bind("<your-key-binding>", "client.server.restart")

-- Open a URL (no default keys)
-- rex.bind("<your-key-binding>", "client.url.open", { url = "<url>" })

-- Session --------------------------------------------------------------------

-- New session (overridden above)
-- rex.bind("cmd+n", "session.new")

-- New session on a chosen host
-- rex.bind("alt+cmd+n", "session.new.on_host")

-- Session picker
-- rex.bind("cmd+k", "session.switch")

-- Go to a specific session (no default keys)
-- rex.bind("<your-key-binding>", "session.select", { session_id = "<session-id>" })

-- Next session (no default keys; bound above)
-- rex.bind("<your-key-binding>", "session.next")

-- Previous session (no default keys; bound above)
-- rex.bind("<your-key-binding>", "session.previous")

-- Rename session (no default keys)
-- rex.bind("<your-key-binding>", "session.rename")

-- Close session (no default keys)
-- rex.bind("<your-key-binding>", "session.close")

-- Reopen last closed pane
-- rex.bind("shift+cmd+t", "session.undo_close")

-- Refresh sessions
-- rex.bind("cmd+r", "session.refresh")

-- Collapse session in sidebar (no default keys)
-- rex.bind("<your-key-binding>", "session.collapse")

-- Expand session in sidebar (no default keys)
-- rex.bind("<your-key-binding>", "session.expand")

-- Collapse all other sessions (no default keys)
-- rex.bind("<your-key-binding>", "session.collapse_others")

-- Host -----------------------------------------------------------------------

-- Switch host (no default keys)
-- rex.bind("<your-key-binding>", "client.host.switch")

-- Add remote host (no default keys)
-- rex.bind("<your-key-binding>", "client.host.add")

-- Remove host (no default keys)
-- rex.bind("<your-key-binding>", "client.host.remove")

-- Connect host (no default keys)
-- rex.bind("<your-key-binding>", "client.host.connect")

-- Disconnect host (no default keys)
-- rex.bind("<your-key-binding>", "client.host.disconnect")

-- Forward a port (no default keys)
-- rex.bind("<your-key-binding>", "client.host.forward_port")

-- Tab ------------------------------------------------------------------------

-- New tab
-- rex.bind("cmd+t", "client.tab.new")

-- Close tab
-- rex.bind("alt+cmd+w", "client.tab.close")

-- Close other tabs (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.close_others")

-- Rename tab (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.rename")

-- Next tab
-- rex.bind("ctrl+tab", "client.tab.next")
-- rex.bind("shift+cmd+]", "client.tab.next")

-- Previous tab
-- rex.bind("ctrl+shift+tab", "client.tab.previous")
-- rex.bind("shift+cmd+[", "client.tab.previous")

-- Go to tab N (-1 = last tab)
-- rex.bind("cmd+1", "client.tab.goto", { index = 1 })
-- rex.bind("cmd+2", "client.tab.goto", { index = 2 })
-- rex.bind("cmd+3", "client.tab.goto", { index = 3 })
-- rex.bind("cmd+4", "client.tab.goto", { index = 4 })
-- rex.bind("cmd+5", "client.tab.goto", { index = 5 })
-- rex.bind("cmd+6", "client.tab.goto", { index = 6 })
-- rex.bind("cmd+7", "client.tab.goto", { index = 7 })
-- rex.bind("cmd+8", "client.tab.goto", { index = 8 })
-- rex.bind("cmd+9", "client.tab.goto", { index = 9 })

-- Move tab in a direction (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.move", { direction = "<direction>" })

-- Move tab earlier
-- rex.bind("ctrl+shift+up", "client.tab.move.backward")

-- Move tab later
-- rex.bind("ctrl+shift+down", "client.tab.move.forward")

-- Move tab to a new window (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.move_to_new_window")

-- Move tab to previous session (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.move_to_previous_session")

-- Move tab to next session (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.move_to_next_session")

-- Mute tab activity (no default keys)
-- rex.bind("<your-key-binding>", "client.tab.mute")

-- Toggle unread marker
-- rex.bind("alt+cmd+u", "client.tab.unread")

-- Pane -----------------------------------------------------------------------

-- Split in a direction: left|right|up|down (no default keys; used above)
-- rex.bind("<your-key-binding>", "pane.split", { direction = "<direction>" })

-- Split left
-- rex.bind("shift+cmd+left", "pane.split.left")

-- Split right
-- rex.bind("cmd+d", "pane.split.right")
-- rex.bind("shift+cmd+right", "pane.split.right")

-- Split up
-- rex.bind("shift+cmd+up", "pane.split.up")

-- Split down
-- rex.bind("shift+cmd+d", "pane.split.down")
-- rex.bind("shift+cmd+down", "pane.split.down")

-- Split best fit
-- rex.bind("cmd+enter", "pane.split.auto")

-- Focus pane in a direction (no default keys)
-- rex.bind("<your-key-binding>", "pane.focus", { direction = "<direction>" })

-- Focus pane left
-- rex.bind("alt+cmd+left", "pane.focus.left")

-- Focus pane right
-- rex.bind("alt+cmd+right", "pane.focus.right")

-- Focus pane up
-- rex.bind("alt+cmd+up", "pane.focus.up")

-- Focus pane down
-- rex.bind("alt+cmd+down", "pane.focus.down")

-- Focus next pane
-- rex.bind("cmd+]", "pane.focus_next")

-- Focus previous pane
-- rex.bind("cmd+[", "pane.focus_previous")

-- Back to the previous pane (any tab/session)
-- rex.bind("alt+cmd+[", "client.navigate.back")

-- Forward in pane history
-- rex.bind("alt+cmd+]", "client.navigate.forward")

-- Move pane in a direction (no default keys)
-- rex.bind("<your-key-binding>", "pane.move", { direction = "<direction>" })

-- Move pane left
-- rex.bind("alt+shift+cmd+left", "pane.move.left")

-- Move pane right
-- rex.bind("alt+shift+cmd+right", "pane.move.right")

-- Move pane up
-- rex.bind("alt+shift+cmd+up", "pane.move.up")

-- Move pane down
-- rex.bind("alt+shift+cmd+down", "pane.move.down")

-- Float/dock pane
-- rex.bind("alt+cmd+enter", "pane.float")

-- New floating pane (no default keys)
-- rex.bind("<your-key-binding>", "pane.new_floating")

-- Minimize floating window
-- rex.bind("alt+cmd+m", "pane.minimize_floating")

-- Minimize all floating windows
-- rex.bind("alt+shift+cmd+enter", "pane.minimize_all_floating")

-- Zoom/unzoom pane (also bound to cmd+z above)
-- rex.bind("shift+cmd+enter", "pane.zoom")

-- Close pane
-- rex.bind("cmd+w", "pane.close")

-- Close other panes (no default keys)
-- rex.bind("<your-key-binding>", "pane.close_others")

-- Balance splits (no default keys)
-- rex.bind("<your-key-binding>", "pane.balance")

-- Resize pane (no default keys)
-- rex.bind("<your-key-binding>", "pane.resize", { direction = "<direction>" })

-- Move pane to new tab (no default keys)
-- rex.bind("<your-key-binding>", "pane.move_to_new_tab")

-- Move pane to a chosen tab (no default keys)
-- rex.bind("<your-key-binding>", "pane.move_to_tab")

-- Open a directory in a new tab
-- rex.bind("shift+cmd+g", "pane.go_to_directory")

-- Go to anything (pane/tab/session)
-- rex.bind("cmd+p", "pane.go_to")

-- View activity (no default keys)
-- rex.bind("<your-key-binding>", "pane.view_activity")

-- Insert a path at the cursor
-- rex.bind("ctrl+cmd+i", "pane.insert_path")

-- Insert a photo (no default keys)
-- rex.bind("<your-key-binding>", "pane.insert_photo")

-- Insert a file (no default keys)
-- rex.bind("<your-key-binding>", "pane.insert_file")

-- Copy block ID (no default keys)
-- rex.bind("<your-key-binding>", "pane.copy_id")

-- Rename pane (no default keys)
-- rex.bind("<your-key-binding>", "pane.rename")

-- Paste into pane (no default keys)
-- rex.bind("<your-key-binding>", "pane.paste")

-- Copy from pane (no default keys)
-- rex.bind("<your-key-binding>", "pane.copy")

-- Select all in pane (no default keys)
-- rex.bind("<your-key-binding>", "pane.select_all")

-- Send a key to the terminal. Defaults use cmd+backspace, cmd+left,
-- cmd+right, alt+left and alt+right for line editing; the docs don't say
-- which key each one sends.
-- rex.bind("<your-key-binding>", "pane.send_key", { key = "<key-to-send>" })

-- Copy mode ------------------------------------------------------------------
-- The single-key defaults only work inside copy mode, so they are not repeated
-- as global binds here; binding "h" globally would break typing.

-- Enter copy mode
-- rex.bind("shift+cmd+c", "pane.copy_mode.enter")

-- Exit copy mode (copy-mode defaults: esc, q)
-- rex.bind("<your-key-binding>", "pane.copy_mode.exit")

-- Move cursor (copy-mode defaults: h/j/k/l, w/b/e, 0, ^, $, H/M/L, g/G, {/},
-- ctrl+u/d/b/f/y/e, arrows, page keys)
-- rex.bind("<your-key-binding>", "pane.copy_mode.move", { to = "<motion>" })

-- Char/line/block selection (copy-mode defaults: v, shift+v, ctrl+v)
-- rex.bind("<your-key-binding>", "pane.copy_mode.select", { mode = "<char|line|block>" })

-- Swap selection ends (copy-mode default: o)
-- rex.bind("<your-key-binding>", "pane.copy_mode.swap_ends")

-- Copy selection (copy-mode defaults: y, enter)
-- rex.bind("<your-key-binding>", "pane.copy_mode.yank")

-- Copy to end of line (copy-mode default: shift+d)
-- rex.bind("<your-key-binding>", "pane.copy_mode.copy_to_line_end")

-- Search forward/backward (copy-mode defaults: /, shift+/)
-- rex.bind("<your-key-binding>", "pane.copy_mode.search", { direction = "<forward|backward>" })

-- Repeat search (copy-mode defaults: n, shift+n)
-- rex.bind("<your-key-binding>", "pane.copy_mode.search_again", { direction = "<same|opposite>" })

-- Find char in line (copy-mode defaults: f, shift+f, t, shift+t)
-- rex.bind("<your-key-binding>", "pane.copy_mode.find", { direction = "<forward|backward>" })

-- Repeat char find (copy-mode defaults: ;  ,)
-- rex.bind("<your-key-binding>", "pane.copy_mode.find_again", { direction = "<same|opposite>" })

-- Type a repeat count (copy-mode defaults: 0-9)
-- rex.bind("<your-key-binding>", "pane.copy_mode.count", { digit = 1 })

-- Keys / modes ---------------------------------------------------------------

-- Send the key to the server (no default keys)
-- rex.bind("<your-key-binding>", "client.key.forward")

-- Enter a key mode (no default keys)
-- rex.bind("<your-key-binding>", "client.mode.enter", { name = "<mode-name>" })

-- Exit the current mode (no default keys)
-- rex.bind("<your-key-binding>", "client.mode.exit")

-- Exit all modes (no default keys)
-- rex.bind("<your-key-binding>", "client.mode.exit_all")

-- Scroll / prompts -----------------------------------------------------------

-- Jump to previous shell prompt
-- rex.bind("cmd+up", "client.prompt.previous")

-- Jump to next shell prompt
-- rex.bind("cmd+down", "client.prompt.next")

-- Scroll page up
-- rex.bind("cmd+pageup", "client.scroll.page_up")

-- Scroll page down
-- rex.bind("cmd+pagedown", "client.scroll.page_down")

-- Scroll N lines (no default keys)
-- rex.bind("<your-key-binding>", "client.scroll.lines", { count = 1 })

-- Scroll N pages (no default keys)
-- rex.bind("<your-key-binding>", "client.scroll.pages", { count = 1 })

-- Scroll to top
-- rex.bind("cmd+home", "client.scroll.top")

-- Scroll to bottom
-- rex.bind("cmd+end", "client.scroll.bottom")

-- Quick Look files/links on screen
-- rex.bind("cmd+y", "client.quick_look")

-- Find -----------------------------------------------------------------------

-- Find
-- rex.bind("cmd+f", "client.find.open")

-- Find next
-- rex.bind("cmd+g", "client.find.next")

-- Find previous
-- rex.bind("shift+cmd+g", "client.find.previous")

-- View -----------------------------------------------------------------------

-- Increase font size
-- rex.bind("cmd+=", "client.font.increase")
-- rex.bind("shift+cmd+=", "client.font.increase")

-- Decrease font size
-- rex.bind("cmd+-", "client.font.decrease")

-- Reset font size
-- rex.bind("cmd+0", "client.font.reset")

-- Toggle sidebar
-- rex.bind("cmd+/", "client.sidebar.toggle")

-- Toggle activity view
-- rex.bind("cmd+.", "client.sidebar.activity.toggle")

-- Group activity by session (no default keys)
-- rex.bind("<your-key-binding>", "client.sidebar.activity.by_session")

-- Group activity by priority (no default keys)
-- rex.bind("<your-key-binding>", "client.sidebar.activity.by_priority")

-- Focus tab filter
-- rex.bind("alt+cmd+f", "client.sidebar.filter.focus")

-- Toggle toolbar layout (overridden above)
-- rex.bind("shift+cmd+s", "client.tab_style.toggle")

-- Reveal toolbar
-- rex.bind("alt+cmd+t", "client.toolbar.reveal")

-- Reveal pane header
-- rex.bind("alt+shift+cmd+t", "client.pane_header.reveal")

-- Change theme (no default keys)
-- rex.bind("<your-key-binding>", "client.theme.change")

-- Import theme file (no default keys)
-- rex.bind("<your-key-binding>", "client.theme.import", { path = "<path>" })

-- Light/dark mode (no default keys)
-- rex.bind("<your-key-binding>", "client.appearance.switch_mode", { mode = "<mode>" })

-- Copy config file path (no default keys)
-- rex.bind("<your-key-binding>", "client.config.copy_path")

-- Reload config (no default keys)
-- rex.bind("<your-key-binding>", "client.config.reload")

-- Settings -------------------------------------------------------------------
-- Every client.setting.* action (about 90: fonts, cursor, colors, padding,
-- notifications, ...) can be bound too. None has a default key. Called
-- without { value = ... }, a setting moves to its next choice.
-- List them all with: rex -C <client> actions | grep client.setting
-- rex.bind("<your-key-binding>", "client.setting.terminal.advanced_fonts.ligatures")
