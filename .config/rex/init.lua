-- Rex config migrated from ~/.tmux.conf and Ghostty.

-- tmux prefix ctrl+b: pass it through to programs that use it themselves.
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Repeat mode for tmux `bind -r` bindings: ctrl+b r enters, enter or escape leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

-- ~/.tmux.conf:9  bind -r k select-pane -U
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })

-- ~/.tmux.conf:10 bind -r j select-pane -D
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })

-- ~/.tmux.conf:11 bind -r h select-pane -L
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("repeat/h", "pane.focus", { direction = "left" })

-- ~/.tmux.conf:12 bind -r l select-pane -R
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })

-- The agent's diff, opened over the tab and closed again with the key.
-- The module is written by `rexiew install`.
local rexiew = require("rexiew")
rexiew.setup({
  key = "shift+cmd+r",
  placement = "overlay",
})

local lua = "/opt/homebrew/share/rex-workspaces/lua/"
package.path = lua .. "?.lua;" .. lua .. "?/init.lua;" .. package.path

local workspaces = require("rex-workspaces")
workspaces.setup({
  -- Full path: the server runs this itself, without a shell's PATH.
  bin = "/opt/homebrew/bin/rex-workspaces",
  -- A directory that doesn't exist is skipped.
  repos = [[for d in ~/Documents/repos ~/Dropbox/repos; do
    if [ -d "$d" ]; then find -H "$d" -maxdepth 2 -name .git -prune | sed 's|/\.git$||'; fi
  done]],
})

-- Pick a repository
rex.bind("cmd+n", "workspaces_open_repo")
-- New worktree tab with Claude
rex.bind("ctrl+cmd+n", "workspaces_open")
