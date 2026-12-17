-- https://wiki.hypr.land/configuring/core/rules/window-rules/
-- https://wiki.hypr.land/configuring/core/rules/workspace-rules/

local config = require("settings.values")

local M = {}

local opacity_rule_name = "app_opacity"

function M.set_opacity_rule(enabled)
	hl.window_rule({ name = opacity_rule_name, enabled = enabled })
end

hl.window_rule({
	match = { class = "(.*localsend_app|.*copyq|.*pavucontrol|.*satty|org.gnome.Settings)" },

	float = true,
	center = true,
	size = { 750, 600 },
})

hl.window_rule({ match = { class = "org.gnome.Calculator|float" }, float = true })
hl.window_rule({ match = { class = "xdg-desktop-portal-gtk|bluetooth" }, float = true, size = { 900, 600 } })
hl.window_rule({ match = { class = "org.gnome.Nautilus" }, float = true, size = { 900, 580 } })

-- workspace assignments
hl.window_rule({ match = { class = "ai.opencode.desktop" }, workspace = 3 })
hl.window_rule({ match = { class = "Postman" }, workspace = 4 })
hl.window_rule({ match = { class = "ticktick" }, workspace = 5 })
hl.window_rule({ match = { class = "vesktop" }, workspace = 9 })
hl.window_rule({ match = { class = "zapfast" }, workspace = 10 })

-- disable screen sharing for zapfast
hl.window_rule({ match = { class = "zapfast" }, no_screen_share = true })

-- don't focus ticktick when open
hl.window_rule({ match = { class = "ticktick" }, suppress_event = "activatefocus" })

-- idle inhibit while watching videos
hl.window_rule({ match = { class = "^(mpv|.+exe|celluloid)$" }, idle_inhibit = "focus" })
hl.window_rule({ match = { class = "^(zen)$", title = "^(.*YouTube.*)$" }, idle_inhibit = "focus" })
hl.window_rule({ match = { class = "^(zen)$" }, idle_inhibit = "fullscreen" })

-- dim around dialogs
hl.window_rule({ match = { class = "xdg-desktop-portal-gtk" }, dim_around = true })
hl.window_rule({ match = { class = "polkit-gnome-authentication-agent-1" }, dim_around = true })
hl.window_rule({ match = { class = "zen", title = "^(File Upload)$" }, dim_around = true })

-- animate walker like app windows
hl.layer_rule({ match = { namespace = "walker" }, animation = "popin 85%" })

-- fade logout dialog
hl.layer_rule({ match = { namespace = "logout_dialog" }, animation = "fade" })

-- don't animate selection and hyprpicker layers
hl.layer_rule({ match = { namespace = "selection" }, no_anim = true })
hl.layer_rule({ match = { namespace = "hyprpicker" }, no_anim = true })

-- scroll sensitivity
hl.window_rule({ match = { class = "org.wezfurlong.wezterm" }, scroll_touchpad = 0.025 })

-- ignore maximize requests from all apps
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- fix xwayland popups
hl.window_rule({
	match = { xwayland = true, class = "win[0-9]+" },

	no_dim = true,
	no_shadow = true,
	no_blur = true,
	opaque = true,
	rounding = 10,
})

-- app opacity
hl.window_rule({
	name = opacity_rule_name,
	match = {
		class = "zen|.*Nautilus|.*pavucontrol|vesktop|ticktick|zapfast|Postman|jetbrains-.*",
		fullscreen = false, -- don't blur fullscreen windows
	},
	opacity = config.window_opacity,
})

-- special workspaces
hl.window_rule({
	match = { class = "scratch" },

	float = true,
	size = { 1100, 800 },
	center = true,
	workspace = "special:scratch silent",
})

hl.window_rule({
	match = { class = "btop" },

	float = true,
	size = { 1261, 823 },
	center = true,
	workspace = "special:btop silent",
})

return M
