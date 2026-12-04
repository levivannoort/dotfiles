-- source: https://www.superlogical.com/rex/docs
--
-- Rex is its own multiplexer (sessions, tabs, splits, persistence), so tmux
-- is not started inside it (see the tmux guard in .zshrc). These bindings
-- keep the tmux muscle memory from ~/.tmux.conf: ctrl+b is the prefix and
-- the keys after it do the same thing they do there.
--
-- Appearance (font, padding, opacity, theme) is not configurable from this
-- file yet; it lives in Rex Settings. The colour theme is themes/mono.ghostty
-- next to this file, imported with:
--   rex do client.theme.import path="$HOME/.config/rex/themes/mono.ghostty"
--
-- Apply changes with `rex config reload`; validate with `rex config check`.

-- ------ prefix passthrough ------
-- Once ctrl+b starts a sequence it no longer reaches the terminal, so a
-- double tap sends one through (same as tmux's `send-prefix`).
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- ------ splits (tmux: bind | / bind -) ------
rex.bind("ctrl+b>shift+\\", "pane.split.right")
rex.bind("ctrl+b>\\", "pane.split.right")
rex.bind("ctrl+b>-", "pane.split.down")

-- ------ pane focus (tmux: bind h/j/k/l) ------
rex.bind("ctrl+b>h", "pane.focus.left")
rex.bind("ctrl+b>j", "pane.focus.down")
rex.bind("ctrl+b>k", "pane.focus.up")
rex.bind("ctrl+b>l", "pane.focus.right")

-- ------ panes (tmux defaults) ------
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>shift+1", "pane.move_to_new_tab") -- tmux: break-pane (!)
rex.bind("ctrl+b>space", "pane.balance")
rex.bind("ctrl+b>[", "pane.copy_mode.enter")   -- vi keys, like mode-keys vi

-- ------ resize mode: ctrl+b R, then h/j/k/l repeatedly, escape to leave ------
rex.mode("resize", { exclusive = true })
rex.bind("ctrl+b>shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })
rex.bind("resize/enter", "client.mode.exit")

-- ------ tabs (tmux windows) ------
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")
rex.bind("ctrl+b>,", "client.tab.rename")
rex.bind("ctrl+b>shift+7", "client.tab.close")       -- tmux: kill-window (&)
for i = 1, 9 do                                      -- base-index 1
  rex.bind("ctrl+b>" .. i, "client.tab.goto", { index = i })
end

-- ------ sessions ------
rex.bind("ctrl+b>s", "session.switch")
rex.bind("ctrl+b>shift+4", "session.rename")         -- tmux: rename-session ($)
rex.bind("ctrl+b>shift+9", "session.previous")      -- tmux: switch-client -p "("
rex.bind("ctrl+b>shift+0", "session.next")          -- tmux: switch-client -n ")"

-- ------ config (tmux: bind r source-file) ------
rex.bind("ctrl+b>r", "client.config.reload")
