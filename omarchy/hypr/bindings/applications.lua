-- Essential application bindings.
o.bind("SUPER + RETURN", "Terminal", { omarchy = "terminal" })
o.bind("SUPER + F", "File manager", { omarchy = "nautilus" })
o.bind("SUPER + ALT + F", "File manager (cwd)", { omarchy = "nautilus-cwd" })
o.bind("SUPER + B", "Browser", { omarchy = "browser" })
o.bind("SUPER + ALT + B", "Browser (private)", { omarchy = "browser --private" })
o.bind("SUPER + N", "Editor", { omarchy = "editor" })

  o.bind("SUPER + ALT + RETURN", "Tmux", { omarchy = "terminal-tmux" })
  o.bind("SUPER + O", "Obsidian", { launch = "obsidian", focus = "^obsidian$" })
  o.bind("SUPER + P", "Passwords", { launch = "keepassxc" })

  -- o.bind("SUPER + E", "Email", { webapp = "https://app.hey.com" })
