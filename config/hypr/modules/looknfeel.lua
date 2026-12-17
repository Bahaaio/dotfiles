-- refer to https://wiki.hypr.land/configuring/core/config-options/

local config = require("settings.values").looknfeel
local theme = require("settings.theme")

hl.config({
	general = {
		gaps_in = config.gaps_in,
		gaps_out = config.gaps_out,

		border_size = config.border_size,

		col = {
			active_border = theme.border.active,
			inactive_border = theme.border.inactive,
		},

		-- set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = config.rounding,
		rounding_power = config.rounding_power,

		-- change transparency of focused and unfocused windows
		active_opacity = config.active_opacity,
		inactive_opacity = config.inactive_opacity,
		fullscreen_opacity = config.fullscreen_opacity,
		dim_inactive = config.dim_inactive,
		dim_strength = config.dim_strength,

		shadow = {
			enabled = config.shadow.enabled,
			range = config.shadow.range,
			render_power = config.shadow.render_power,
		},

		-- https://wiki.hypr.land/configuring/core/config-options/#blur
		blur = {
			enabled = config.blur.enabled,
			popups = config.blur.popups,
			size = config.blur.size,
			passes = config.blur.passes,
			contrast = config.blur.contrast,
		},
	},

	-- https://wiki.hypr.land/configuring/core/config-options/#group
	group = {
		col = {
			border_active = theme.group.border_active,
			border_inactive = theme.group.border_inactive,
		},

		groupbar = {
			font_size = config.groupbar.font_size,
			font_weight_active = config.groupbar.font_weight_active,
			font_weight_inactive = config.groupbar.font_weight_inactive,

			indicator_height = config.groupbar.indicator_height,
			indicator_gap = config.groupbar.indicator_gap,
			height = config.groupbar.height,
			gaps_in = config.groupbar.gaps_in,
			gaps_out = config.groupbar.gaps_out,

			text_color = theme.groupbar.text,
			text_color_inactive = theme.groupbar.text_inactive,

			col = {
				active = theme.groupbar.active,
				inactive = theme.groupbar.inactive,
			},

			gradients = config.groupbar.gradients,
			gradient_rounding = config.groupbar.gradient_rounding,
			gradient_round_only_edges = config.groupbar.gradient_round_only_edges,
		},
	},

	-- https://wiki.hypr.land/configuring/layouts/dwindle-layout/
	dwindle = {
		preserve_split = true,
		force_split = 2,
	},

	-- https://wiki.hypr.land/configuring/core/config-options/#misc
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		focus_on_activate = true,
		anr_missed_pings = 3,
		on_focus_under_fullscreen = 1,
	},
})

return config
