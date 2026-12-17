-- central configuration values for Hyprland modules.

local M = {
	monitors = {
		internal = "eDP-1",
		internal_scale = 1.2,
		default_mode = "mirror",
	},

	touchpad = {
		enabled = false,
	},

	looknfeel = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 0,
		rounding = 16,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		fullscreen_opacity = 1.0,
		dim_inactive = false,
		dim_strength = 0.5,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
		},

		blur = {
			enabled = true,
			popups = true,
			size = 12,
			passes = 2,
			contrast = 1.5,
		},

		groupbar = {
			font_size = 14,
			font_weight_active = "ultraheavy",
			font_weight_inactive = "normal",
			indicator_height = 0,
			indicator_gap = 5,
			height = 20,
			gaps_in = 5,
			gaps_out = 0,
			gradients = true,
			gradient_rounding = 0,
			gradient_round_only_edges = false,
		},
	},

	focus = {
		gaps_in = 0,
		gaps_out = 0,
		rounding = 0,
		dim_inactive = false,
		shadow = { enabled = false },
		blur = { enabled = false },
		animations = { enabled = false },
	},

	animations = {
		enabled = true,
	},

	keybinds = {
		mod = "SUPER",
		resize_step = 30,
		workspace_count = 10,
	},

	window_opacity = 0.9,
}

return M
