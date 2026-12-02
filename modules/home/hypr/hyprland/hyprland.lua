local mainMod = "SUPER"

----------------
-- MONITORS
----------------

hl.monitor({
    output = "eDP-1",
    mode = "2880x1800@120.0Hz",
    position = "0x0",
    scale = 2,
})

hl.monitor({
    output = "eDP-2",
    mode = "2880x1800@120.0Hz",
    position = "0x900",
    scale = 2,
})

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("import_env tmux")
    hl.exec_cmd("import_env system")
    hl.exec_cmd("mako")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("clickup")
    hl.exec_cmd("discord")
    hl.exec_cmd("sudo btmgmt le on")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

-- Environment Decoration
hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 4,
        border_size = 1,

        col = {
            active_border = "rgb(1793d0)",
            inactive_border = "rgb(000000)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 4,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 1,
        disable_hyprland_logo = false,
        disable_splash_rendering = true,
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Animations
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    bezier = "default",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 7,
    bezier = "default",
    style = "popin 80%",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 10,
    bezier = "default",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 8,
    bezier = "default",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "default",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6,
    bezier = "default",
})

-- Variables
local useWayland = "--enable-features=UseOzonePlatform --ozone-platform=wayland"

local spotifyIcon = "~/Pictures/Icons/spotify.png"
local discordIcon = "~/Pictures/Icons/discord.png"
local clickUpIcon = "~/Pictures/Icons/clickup.png"
local obsidianIcon = "~/Pictures/Icons/obsidian.png"

-- Focus existing application or start application if not open
local function focusOrLaunch(className, command, icon, appName)
    local window = hl.get_window("class:" .. className)

    if window then
        hl.dispatch(hl.dsp.focus({ window = window }))
    else
        hl.dispatch(hl.dsp.exec_cmd("notify-send -i " .. icon .. " 'Starting " .. appName .. "'"))
        hl.dispatch(hl.dsp.exec_cmd(command))
    end
end

hl.bind(mainMod .. " + CTRL + S", function()
    focusOrLaunch("spotify", "spotify " .. useWayland, spotifyIcon, "Spotify")
end)

hl.bind(mainMod .. " + CTRL + D", function()
    focusOrLaunch("discord", "discord " .. useWayland, discordIcon, "Discord")
end)

hl.bind(mainMod .. " + CTRL + C", function()
    focusOrLaunch("ClickUp", "clickup " .. useWayland, clickUpIcon, "ClickUp")
end)

hl.bind(mainMod .. " + CTRL + O", function()
    focusOrLaunch("md.Obsidian", "obsidian " .. useWayland, obsidianIcon, "Obsidian")
end)

-- Window Dispatchers
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Application Shortcuts
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("ghostty -e load_tmux"))
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("ghostty"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("rofi -show || (pkill rofi && rofi -show)"))

-- Screenshots
hl.bind(
    mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd([[grim -g "$(slurp -d -w 0)" - | wl-copy; notify-send 'Image copied to clipboard']])
)

hl.bind(
    mainMod .. " + ALT + S",
    hl.dsp.exec_cmd([[grim -g "$(slurp -d -w 0)"; notify-send 'Image saved to ~/Pictures/']])
)

-- Focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Workspaces
hl.bind(mainMod .. " + code:49", hl.dsp.focus({ workspace = "previous" }))

for i = 1, 10 do
    local key = tostring(i % 10)

    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Window Actions
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + P", function()
    hl.dispatch(hl.dsp.window.pin())
    hl.dispatch(hl.dsp.exec_cmd("notify-send 'Window pin toggled'"))
end)

-- Waybar
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("pkill waybar || waybar"))

-- Lock Screen
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("systemctl suspend"), { locked = true })

-- Audio
local lockedRepeating = {
    locked = true,
    repeating = true,
}

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("amixer set Master toggle"), lockedRepeating)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("amixer set Master 5%-"), lockedRepeating)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("amixer set Master 5%+"), lockedRepeating)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), lockedRepeating)

hl.bind("F1", hl.dsp.exec_cmd("amixer set Master toggle"), lockedRepeating)
hl.bind("F2", hl.dsp.exec_cmd("amixer set Master 5%-"), lockedRepeating)
hl.bind("F3", hl.dsp.exec_cmd("amixer set Master 5%+"), lockedRepeating)
hl.bind("F7", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), lockedRepeating)

-- Brightness
hl.bind("F5", hl.dsp.exec_cmd("set-brightness 5%-"), lockedRepeating)
hl.bind("F6", hl.dsp.exec_cmd("set-brightness 5%+"), lockedRepeating)

-- Repeating Binds
local repeating = {
    repeating = true,
}

-- Switch workspaces
hl.bind(mainMod .. " + ALT + left", hl.dsp.focus({ workspace = "e-1" }), repeating)
hl.bind(mainMod .. " + ALT + right", hl.dsp.focus({ workspace = "e+1" }), repeating)

-- Resize windows
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), repeating)

-- Move windows
hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.move({ direction = "left" }), repeating)
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }), repeating)
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.move({ direction = "down" }), repeating)
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.move({ direction = "up" }), repeating)

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), repeating)
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), repeating)

-- Mouse side buttons: volume
hl.bind("mouse:276", hl.dsp.exec_cmd("amixer set Master 5%+"), repeating)
hl.bind("mouse:275", hl.dsp.exec_cmd("amixer set Master 5%-"), repeating)

-- Mouse side buttons: window movement / resizing
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Window Rules
hl.window_rule({
    name = "Firefox PiP",
    match = {
        initial_class = "firefox",
        initial_title = "^Picture.*$",
    },
    pin = true,
    float = true,
    size = "(monitor_w*.4) (monitor_h*.4)",
})

hl.window_rule({
    name = "mpv",
    match = {
        class = "mpv",
    },
    pin = true,
    float = true,
    size = "(monitor_w*.4) (monitor_h*.4)",
})

hl.window_rule({
    name = "Discord",
    match = {
        initial_class = "discord",
    },
    workspace = "11 silent",
    monitor = 0,
})

hl.window_rule({
    name = "Spotify",
    match = {
        initial_class = "spotify",
    },
    workspace = "12 silent",
    monitor = 0,
})

hl.window_rule({
    name = "ClickUp",
    match = {
        initial_class = "ClickUp",
    },
    workspace = "13 silent",
    monitor = 0,
})

hl.window_rule({
    name = "Obsidian",
    match = {
        initial_class = "md.Obsidian",
    },
    workspace = "14 silent",
    monitor = 0,
})

hl.window_rule({
    name = "ProtonVPN",
    match = {
        initial_title = "Proton VPN",
    },
    size = "(400) (700)",
    center = true,
})

hl.window_rule({
    name = "Matlab",
    match = {
        initial_title = "MATLAB",
    },
    float = false,
})

-- All windows
hl.window_rule({
    name = "All",
    match = {
        initial_class = ".*",
    },
    suppress_event = "maximize",
})
