o.bind("SUPER + BACKSPACE", "Close window", hl.dsp.window.close())
o.bind("SUPER + SHIFT + BACKSPACE", "Close all windows", "omarchy-hyprland-window-close-all")

o.bind("SUPER + CTRL + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
o.bind("SUPER + CTRL + minus", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("SUPER + CTRL + T", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))

o.bind("SUPER + SHIFT + H", "Move window to the left", hl.dsp.window.move({ direction = "l" }))
o.bind("SUPER + SHIFT + L", "Move window to the right", hl.dsp.window.move({ direction = "r" }))
o.bind("SUPER + SHIFT + K", "Move window up", hl.dsp.window.move({ direction = "u" }))
o.bind("SUPER + SHIFT + J", "Move window down", hl.dsp.window.move({ direction = "d" }))
o.bind("SUPER + SHIFT + LEFT", "Move window to the left", hl.dsp.window.move({ direction = "l" }))
o.bind("SUPER + SHIFT + RIGHT", "Move window to the right", hl.dsp.window.move({ direction = "r" }))
o.bind("SUPER + SHIFT + UP", "Move window up", hl.dsp.window.move({ direction = "u" }))
o.bind("SUPER + SHIFT + DOWN", "Move window down", hl.dsp.window.move({ direction = "d" }))

o.bind("SUPER + TAB", "Next workspace", hl.dsp.focus({ workspace = "e+1" }))
o.bind("SUPER + SHIFT + TAB", "Previous workspace", hl.dsp.focus({ workspace = "e-1" }))

o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + LEFT", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + RIGHT", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + UP", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + DOWN", "Focus on below window", hl.dsp.focus({ direction = "d" }))

for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  o.bind("SUPER + " .. key, "Switch to workspace " .. workspace, hl.dsp.focus({ workspace = tostring(workspace) }))
  o.bind("SUPER + SHIFT + " .. key, "Move window to workspace " .. workspace, hl.dsp.window.move({ workspace = tostring(workspace) }))
  o.bind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. workspace, hl.dsp.window.move({ workspace = tostring(workspace), follow = false }))
end


o.bind("SUPER + mouse:272", "Move window", hl.dsp.window.drag(), { mouse = true })
o.bind("SUPER + mouse:273", "Resize window", hl.dsp.window.resize(), { mouse = true })
o.bind("SUPER + ALT + H", "Shrink window horizontal", hl.dsp.window.resize({ x = -20 , y = 0, relative = true}))
o.bind("SUPER + ALT + L", "Expand window horizontal", hl.dsp.window.resize({ x = 20 , y = 0, relative = true}))
o.bind("SUPER + ALT + J", "Shrink window vertical", hl.dsp.window.resize({ x = - 0 , y = -20, relative = true}))
o.bind("SUPER + ALT + K", "Shrink window vertical", hl.dsp.window.resize({ x = - 0 , y = 20, relative = true}))
o.bind("SUPER + ALT + LEFT", "Shrink window horizontal", hl.dsp.window.resize({ x = -20 , y = 0, relative = true}))
o.bind("SUPER + ALT + RIGHT", "Expand window horizontal", hl.dsp.window.resize({ x = 20 , y = 0, relative = true}))
o.bind("SUPER + ALT + DOWN", "Shrink window vertical", hl.dsp.window.resize({ x = - 0 , y = -20, relative = true}))
o.bind("SUPER + ALT + UP", "Shrink window vertical", hl.dsp.window.resize({ x = - 0 , y = 20, relative = true}))

