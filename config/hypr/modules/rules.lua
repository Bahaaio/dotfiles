-- https://wiki.hypr.land/configuring/core/rules/window-rules/
-- https://wiki.hypr.land/configuring/core/rules/workspace-rules/

local config = require("settings.values")

local M = {}

local opacity_rule_name = "app_opacity"

local function percent(width, height)
	return {
		("monitor_w * %s"):format(width),
		("monitor_h * %s"):format(height),
	}
end

function M.set_opacity_rule(enabled)
	hl.window_rule({ name = opacity_rule_name, enabled = enabled })
end

hl.window_rule({
	match = { class = "(.*localsend_app|.*copyq|.*pavucontrol|org.gnome.Settings)" },

	float = true,
	center = true,
	size = percent(0.47, 0.6),
})

hl.window_rule({
	match = { class = "dev.faetalize.waytator" },

	float = true,
	center = true,
	size = percent(0.6, 0.6),
	no_anim = true,
	dim_around = true,
})

hl.window_rule({ match = { class = "org.gnome.Calculator|float" }, float = true })
hl.window_rule({ match = { class = "xdg-desktop-portal-gtk|bluetooth" }, float = true, size = percent(0.56, 0.6) })
hl.window_rule({ match = { class = "org.gnome.Nautilus" }, float = true, size = percent(0.52, 0.52) })

-- workspace assignments
hl.window_rule({ match = { class = "ai.opencode.desktop" }, workspace = 3 })
hl.window_rule({ match = { class = "org.gnome.Papers" }, workspace = 4 })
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

-- don't animate capture UI
hl.layer_rule({ match = { namespace = "waytator-capture" }, no_anim = true })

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
		class = "zen|.*Nautilus|.*pavucontrol|vesktop|ticktick|zapfast|jetbrains-.*",
		fullscreen = false, -- don't blur fullscreen windows
	},
	opacity = config.window_opacity,
})

-- special workspaces
hl.window_rule({
	match = { class = "scratch" },

	float = true,
	size = percent(0.69, 0.8),
	center = true,
	workspace = "special:scratch silent",
})

hl.window_rule({
	match = { class = "btop" },

	float = true,
	size = percent(0.79, 0.82),
	center = true,
	workspace = "special:btop silent",
})

return M
