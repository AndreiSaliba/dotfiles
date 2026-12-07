local function terminal_action(name, title, key)
  rex.action {
    name = name,
    title = title,
    run = function(ctx)
      local _, err = rex.block.call(
        "com.superlogical.terminal",
        "write",
        { block_id = ctx.block_id, data = name .. "\r" }
      )
      if err then error(err, 0) end
    end,
  }

  rex.bind(key, name)
end

terminal_action("lazygit", "Open LazyGit", "cmd+shift+l")
terminal_action("opencode", "Open OpenCode", "cmd+shift+o")

-- Keyboard Shortcuts
rex.bind("alt+cmd+tab", "pane.new_floating")
