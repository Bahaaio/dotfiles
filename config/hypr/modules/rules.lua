-- https://wiki.hypr.land/configuring/core/rules/window-rules/
-- https://wiki.hypr.land/configuring/core/rules/workspace-rules/

local config = require("settings.values")

local M = {}

local opacity_rule_name = "app_opacity"

-- toggled by focus mode
function M.set_opacity_rule(enabled)
	hl.window_rule({ name = opacity_rule_name, enabled = enabled })
end

-- width and height as fractions of the monitor
local function fraction(width, height)
	return {
		("monitor_w * %s"):format(width),
		("monitor_h * %s"):format(height),
	}
end

-- floating, centered, and dimmed dialog
local function dialog(classes, size, workspace)
	hl.window_rule({
		match = { class = classes },
		float = true,
		center = true,
		size = size,
		dim_around = true,
		workspace = workspace,
	})
end

-- dialog on a named special workspace
local function special(name, size)
	dialog(name, size, ("special:%s silent"):format(name))
end

-- dialogs and popups
dialog(".*localsend_app|.*copyq|.*pavucontrol|org.gnome.Settings", fraction(0.47, 0.6))
dialog("xdg-desktop-portal-gtk|bluetooth", fraction(0.56, 0.6))
dialog("dev.faetalize.waytator", fraction(0.6, 0.6))

-- floating windows
hl.window_rule({ match = { class = "org.gnome.Calculator" }, float = true })
hl.window_rule({ match = { class = "org.gnome.Nautilus" }, float = true, size = fraction(0.52, 0.52) })

-- workspace assignments
hl.window_rule({ match = { class = "ai.opencode.desktop|google-chrome" }, workspace = 3 })
hl.window_rule({ match = { class = "org.gnome.Papers" }, workspace = 4 })
hl.window_rule({ match = { class = "ticktick" }, workspace = 5 })
hl.window_rule({ match = { class = "vesktop" }, workspace = 9 })
hl.window_rule({ match = { class = "zapfast" }, workspace = 10 })

-- disable screen sharing for zapfast
hl.window_rule({ match = { class = "zapfast" }, no_screen_share = true })

-- don't focus ticktick when open
hl.window_rule({ match = { class = "ticktick" }, suppress_event = "activatefocus" })

-- idle inhibit
hl.window_rule({ match = { class = "^(mpv|.+exe|celluloid)$" }, idle_inhibit = "focus" })
hl.window_rule({ match = { class = "^(zen)$" }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { class = "^(zen)$", title = "^(.*YouTube.*)$" }, idle_inhibit = "focus" })

-- dim around dialogs
hl.window_rule({ match = { class = "polkit-gnome-authentication-agent-1" }, dim_around = true })
hl.window_rule({ match = { class = "zen", title = "^(File Upload)$" }, dim_around = true })

-- animate walker like app windows
hl.layer_rule({ match = { namespace = "walker" }, animation = "popin 85%" })

-- fade hyprpaper
hl.layer_rule({ match = { namespace = "hyprpaper" }, animation = "fade" })

-- fade logout dialog
hl.layer_rule({ match = { namespace = "logout_dialog" }, animation = "fade" })

-- don't animate capture ui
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
special("scratch", fraction(0.69, 0.8))
special("btop", fraction(0.79, 0.82))

return M
