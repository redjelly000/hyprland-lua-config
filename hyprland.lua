--------------------------------------------------
-- HYPRLAND CONFIGURATION
-- Arch Linux | Hyprland 0.57+
--------------------------------------------------

--------------------------------------------------
-- 1. MONITORS
--------------------------------------------------

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})


--------------------------------------------------
-- 2. APPLICATIONS
--------------------------------------------------

local terminal = "kitty"
local fileManager = "dolphin"
local menu = "hyprlauncher"


--------------------------------------------------
-- 3. ENVIRONMENT VARIABLES
--------------------------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


--------------------------------------------------
-- 4. GENERAL SETTINGS
--------------------------------------------------

hl.config({

    general = {

        gaps_in = 5,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(33ccffee)",
                    "rgba(00ff99ee)"
                },
                angle = 45
            },

            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = false,
        allow_tearing = false,

        layout = "dwindle",
    },


--------------------------------------------------
-- 5. DECORATION
--------------------------------------------------

    decoration = {

        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },


--------------------------------------------------
-- 6. ANIMATIONS
--------------------------------------------------

    animations = {
        enabled = true,
    },


--------------------------------------------------
-- 7. INPUT
--------------------------------------------------

    input = {

        kb_layout = "us",

        repeat_rate = 25,
        repeat_delay = 600,

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            tap-to-click = true,
        },
    },

})


--------------------------------------------------
-- 8. ANIMATION CURVES
--------------------------------------------------

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {
        {0.23, 1},
        {0.32, 1}
    }
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {
        {0.65, 0.05},
        {0.36, 1}
    }
})

hl.curve("linear", {
    type = "bezier",
    points = {
        {0, 0},
        {1, 1}
    }
})


--------------------------------------------------
-- 9. ANIMATION SETTINGS
--------------------------------------------------

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "default"
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint"
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "popin"
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 3,
    bezier = "linear"
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3,
    bezier = "linear"
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 4,
    bezier = "easeInOutCubic",
    style = "fade"
})


--------------------------------------------------
-- 10. KEYBINDINGS
--------------------------------------------------

-- Terminal
hl.bind("SUPER + RETURN",
    hl.dsp.exec_cmd(terminal)
)

-- Application launcher
hl.bind("SUPER + R",
    hl.dsp.exec_cmd(menu)
)

-- File manager
hl.bind("SUPER + E",
    hl.dsp.exec_cmd(fileManager)
)

-- Close active window
hl.bind("SUPER + Q",
    hl.dsp.kill_active()
)

-- Exit Hyprland
hl.bind("SUPER + M",
    hl.dsp.exit()
)

-- Reload configuration
hl.bind("SUPER + SHIFT + R",
    hl.dsp.exec_cmd("hyprctl reload")
)


--------------------------------------------------
-- 11. WINDOW MANAGEMENT
--------------------------------------------------

-- Toggle floating
hl.bind("SUPER + V",
    hl.dsp.toggle_floating()
)

-- Toggle fullscreen
hl.bind("SUPER + F",
    hl.dsp.fullscreen()
)

-- Move focus
hl.bind("SUPER + LEFT",
    hl.dsp.move_focus("l")
)

hl.bind("SUPER + RIGHT",
    hl.dsp.move_focus("r")
)

hl.bind("SUPER + UP",
    hl.dsp.move_focus("u")
)

hl.bind("SUPER + DOWN",
    hl.dsp.move_focus("d")
)


--------------------------------------------------
-- 12. WORKSPACES
--------------------------------------------------

for i = 1, 9 do

    hl.bind("SUPER + " .. i,
        hl.dsp.switch_workspace(i)
    )

    hl.bind("SUPER + SHIFT + " .. i,
        hl.dsp.move_to_workspace(i)
    )

end


--------------------------------------------------
-- 13. SCREENSHOT
--------------------------------------------------

hl.bind("SUPER + SHIFT + S",
    hl.dsp.exec_cmd("grim -g \"$(slurp)\" ~/Pictures/screenshot.png")
)


--------------------------------------------------
-- 14. AUTOSTART
--------------------------------------------------

hl.on("hyprland.start", function()

    -- Wallpaper
    hl.exec_cmd("hyprpaper")

    -- Status bar
    hl.exec_cmd("waybar")

    -- Notification daemon
    hl.exec_cmd("mako")

    -- Authentication agent
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

end)


--------------------------------------------------
-- END OF CONFIGURATION
--------------------------------------------------