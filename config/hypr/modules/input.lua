hl.config({
	-- https://wiki.hypr.land/configuring/core/config-options/#input
	input = {
		kb_layout = "us, ara",
		kb_variant = "",
		kb_model = "",

		-- swap esc and capslock, and use super+space to switch layout
		kb_options = "caps:swapescape,grp:win_space_toggle",
		kb_rules = "",

		numlock_by_default = true,

		follow_mouse = 1,
		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		repeat_rate = 35,
		repeat_delay = 200,

		-- https://wiki.hypr.land/configuring/core/config-options/#touchpad
		touchpad = {
			natural_scroll = true,
			scroll_factor = 0.4,
		},
	},

	-- https://wiki.hypr.land/configuring/core/config-options/#misc
	misc = {
		key_press_enables_dpms = true,
		mouse_move_enables_dpms = true,
	},
})

-- https://wiki.hypr.land/configuring/core/binds/gestures/
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "vertical", action = "fullscreen" })
