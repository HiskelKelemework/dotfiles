-- Migrated from ~/.tmux.conf (prefix ctrl+s)
rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })

-- vim style pane navigation (~/.tmux.conf:19-22)
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })

-- tmux-sessionizer (~/.tmux.conf:5): Rex version, opened in a new window
rex.action{
  name  = "sessionizer",
  title = "Tmux Sessionizer",
  run   = function(ctx, args)
    local w, err = rex.session.new_window{
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        options = { command = { os.getenv("HOME") .. "/.local/bin/rex-sessionizer" } },
      },
    }
    if err ~= nil then error(err, 0) end
    -- show the new window in the app that pressed the key
    rex.client.queue("session.select", { session_id = ctx.session_id, window_id = w.window_id })
  end,
}
rex.bind("ctrl+s>f", "sessionizer")

-- session picker on ctrl+s s instead of cmd+k
rex.bind("ctrl+s>s", "session.switch")

-- tmux-style tabs
rex.bind("ctrl+s>c", "client.tab.new")
rex.bind("ctrl+s>n", "client.tab.next")
rex.bind("ctrl+s>p", "client.tab.previous")
