require("keybindings")
require("windowrules")

--###############
--## MONITORS ###
--###############
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@60",
    position = "-1920x0",
    scale    = 1,
})

hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@144",
    position = "0x0",
    scale    = 1,
})

--################
--## AUTOSTART ###
--################

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("qs -c noctalia-shell")
end)

--############################
--## ENVIRONMENT VARIABLES ###
--############################

hl.env("XCURSOR_SIZE", 24)
hl.env("HYPRCURSOR_SIZE", 24)
hl.env("EDITOR", "nvim")

--############
--## CONFIG ##
--############

hl.config({
    input = {
        kb_layout = "de",
   },
})

hl.config({
    misc = {
        force_default_wallpaper = 1,
        -- Set to 0 or 1 to disable the anime mascot wallpapers
        on_focus_under_fullscreen = 0,
        -- If window is fullscreen, monitor blocked for opening new windows.
        disable_hyprland_logo = true,
        -- If true disables the random hyprland logo / anime girl background. :(
    },
})

-- unscale XWayland

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

--#############################

--## WINDOWS AND WORKSPACES ###

--#############################

-- See https://wiki.hypr.land/Configuring/Window-Rules/ for more

-- See https://wiki.hypr.land/Configuring/Workspace-Rules/ for workspace rules

hl.workspace_rule({
    workspace = 1,
    default = true,
    persistent = true,
    monitor = "HDMI-A-1",
})

hl.workspace_rule({
    workspace = 2,
    persistent = true,
    monitor = "HDMI-A-1",
})

hl.workspace_rule({
    workspace = 3,
    persistent = true,
    monitor = "HDMI-A-1",
})

hl.workspace_rule({
    workspace = 7,
    default = true,
    persistent = true,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = 8,
    persistent = true,
    monitor = "DP-1",
})

hl.workspace_rule({
    workspace = 9,
    persistent = true,
    monitor = "DP-1",
})


--####################
--## LOOK AND FEEL ###
--####################

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 2,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = true,
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
    },
})

hl.config({
    decoration = {
        rounding = 10,
        rounding_power = 0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },
})

hl.config({
    animations = {
        enabled = true,
    },
})


