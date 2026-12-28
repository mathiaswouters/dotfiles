-- Migrated from ~/.config/tmux/tmux.conf. The tmux prefix, ctrl+a, starts every sequence.

-- Send ctrl+a itself to the program in the pane
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Tabs
rex.bind("ctrl+a>c", "client.tab.new")

-- Split panes
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })

-- Focus panes with Vim keys
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- Focus panes with arrow keys
rex.bind("ctrl+a>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>right", "pane.focus", { direction = "right" })

-- Repeat mode, for tmux's `bind -r`: ctrl+a then ctrl+r enters, enter or escape leaves
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

-- Resize panes with shift + Vim keys
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- Resize panes with shift + arrow keys
rex.bind("ctrl+a>shift+left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>shift+down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>shift+up", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+up", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>shift+right", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/shift+right", "pane.resize", { amount = 5, direction = "right" })

-- Zoom the pane
rex.bind("ctrl+a>m", "pane.zoom")

-- Reload the Rex config
rex.bind("ctrl+a>r", "client.config.reload")
