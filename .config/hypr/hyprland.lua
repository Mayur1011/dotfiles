-- - Hyprland Lua config. See https://wiki.hypr.land/configuring/

------------------
---- COLORS ------
------------------

-- Read $name = value pairs from the generated colors.conf (keeps your color generator working)
local c = {}
for line in io.lines(os.getenv("HOME") .. "/.config/hypr/colors.conf") do
    local k, v = line:match("^%$([%w_]+)%s*=%s*(.-)%s*$")
    if k then c[k] = v end
end

------------------
---- MONITORS ----
------------------

hl.monitor({ output = "eDP-1",    mode = "1920x1200", position = "0x0",  scale = 1 })
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1 })

---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "alacritty"
local herdr       = terminal .. " -e /home/mayur/.local/bin/herdr"
local menu        = "vicinae toggle"
local clipboard   = "vicinae deeplink vicinae://launch/clipboard/history"
local screenshot  = "/home/mayur/.local/bin/hyprshot --freeze -m "
local wallpaper   = "vicinae deeplink vicinae://launch/@sovereign/store.vicinae.awww-switcher/wpgrid"
local browser     = "flatpak run app.zen_browser.zen"
local code_editor = "code"
local power_menu  = "vicinae deeplink vicinae://launch/power?toggle=true"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("dunst")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")  -- text only
    hl.exec_cmd("wl-paste --type image --watch cliphist store") -- images only
    hl.exec_cmd("swww-daemon && swww img ~/.config/background")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("vicinae server --replace")

    -- Sync display variables with D-Bus and systemd
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Bypass the strict graphical-session dependency rule and trigger the service
    hl.exec_cmd("systemctl --user start --ignore-dependencies xdg-desktop-portal.service")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 1,
        gaps_out = { top = 1, right = 1, bottom = 0, left = 1 },

        border_size = 1,

        col = {
            active_border   = c.primary,
            inactive_border = c.outline_variant,
        },

        resize_on_border = true,
        allow_tearing    = true,
        layout           = "dwindle",

        snap = {
            enabled      = true,
            window_gap   = 4,
            monitor_gap  = 5,
            respect_gaps = true,
        },
    },

    animations = {
        enabled = false,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },

    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll = true,
        },
    },
})

-- Animations (inactive while animations.enabled = false)
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- "Smart gaps": no gaps/border when only one tiled window
hl.workspace_rule({ workspace = "w[tv1]",        gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "special:magic", gaps_out = 15 })

hl.window_rule({
    name  = "no-border-single-tiled",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
})

---------------
---- INPUT ----
---------------

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"
local function key(k) return mainMod .. " + " .. k end

hl.bind(key("T"),   hl.dsp.exec_cmd(terminal))
hl.bind(key("F11"), hl.dsp.window.fullscreen())
hl.bind(key("Q"),   hl.dsp.window.close())
hl.bind(key("F"),   hl.dsp.window.float({ action = "toggle" }))
hl.bind(key("R"),   hl.dsp.exec_cmd(menu))
hl.bind(key("P"),   hl.dsp.window.pseudo()) -- dwindle
hl.bind(key("B"),   hl.dsp.exec_cmd(browser))
hl.bind(key("C"),   hl.dsp.exec_cmd(code_editor))
hl.bind(key("H"),   hl.dsp.exec_cmd(herdr))

-- Move focus
hl.bind(key("left"),  hl.dsp.focus({ direction = "left" }))
hl.bind(key("right"), hl.dsp.focus({ direction = "right" }))
hl.bind(key("up"),    hl.dsp.focus({ direction = "up" }))
hl.bind(key("down"),  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces / move window to workspace with [0-9]
for i = 1, 10 do
    local k = i % 10 -- 10 maps to key 0
    hl.bind(key(k),              hl.dsp.focus({ workspace = i }))
    hl.bind(key("SHIFT + " .. k), hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(key("S"),         hl.dsp.workspace.toggle_special("magic"))
hl.bind(key("SHIFT + S"), hl.dsp.window.move({ workspace = "special:magic" }))

-- Move/resize windows with LMB/RMB drag
hl.bind(key("mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key("mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Custom
hl.bind(key("W"),         hl.dsp.exec_cmd(wallpaper))
hl.bind(key("V"),         hl.dsp.exec_cmd(clipboard))
hl.bind(key("L"),         hl.dsp.exec_cmd("hyprlock"))
hl.bind(key("X"),         hl.dsp.exec_cmd(power_menu))
hl.bind("Print",          hl.dsp.exec_cmd(screenshot .. "region -o ~/Pictures/Screenshots"))
-- hl.bind(key("Print"),     hl.dsp.exec_cmd(screenshot .. "window"))
-- hl.bind("SHIFT + Print",  hl.dsp.exec_cmd(screenshot .. "output"))
hl.bind(key("SHIFT + R"), hl.dsp.exec_cmd("~/.config/hypr/scripts/restart-waybar.sh"))
hl.bind(key("SHIFT + H"), hl.dsp.exec_cmd("~/.config/hypr/scripts/waybar_reload"))
hl.bind(key("N"),         hl.dsp.exec_cmd("~/.config/hypr/scripts/hyprsunset.sh"))

-- Resize active window (repeat while held)
hl.bind(key("SHIFT + right"), hl.dsp.window.resize({ x = 10,  y = 0,   relative = true }), { repeating = true })
hl.bind(key("SHIFT + left"),  hl.dsp.window.resize({ x = -10, y = 0,   relative = true }), { repeating = true })
hl.bind(key("SHIFT + up"),    hl.dsp.window.resize({ x = 0,   y = -10, relative = true }), { repeating = true })
hl.bind(key("SHIFT + down"),  hl.dsp.window.resize({ x = 0,   y = 10,  relative = true }), { repeating = true })

-- Volume and brightness keys
local scripts = "~/.config/hypr/scripts/"
local held = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(scripts .. "volume.sh --inc"),        held)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(scripts .. "volume.sh --dec"),        held)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(scripts .. "volume.sh --toggle"),     held)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(scripts .. "volume.sh --toggle-mic"), held)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(scripts .. "brightness.sh --inc"),    held)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(scripts .. "brightness.sh --dec"),    held)

-- Media keys (requires playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "blueman-float",
    match = { class = "^(blueman-manager)$" },
    float = true,
    size  = "400 400",
    move  = "monitor_w-window_w-70 40",
})

hl.window_rule({
    -- Ignore maximize requests from apps
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})
