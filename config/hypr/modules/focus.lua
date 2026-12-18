local settings = require("settings.values")
local state = require("lib.state")
local osd = require("lib.osd")
local rules = require("modules.rules")

local focus = settings.focus
local looknfeel = settings.looknfeel
local animations = settings.animations

local M = {}

local key = "focus_mode"
local enabled = state.get_bool(key, false)

local function apply_kitty_opacity()
	state.set("kitty-opacity.conf", enabled and "background_opacity 1.0" or "")
end

local function apply()
	local values = enabled and focus or looknfeel
	local animation_config = enabled and focus.animations or animations

	hl.config({
		general = {
			gaps_in = values.gaps_in,
			gaps_out = values.gaps_out,
		},
		decoration = {
			rounding = values.rounding,
			dim_inactive = values.dim_inactive,
			shadow = { enabled = values.shadow.enabled },
			blur = { enabled = values.blur.enabled },
		},
		animations = { enabled = animation_config.enabled },
	})

	rules.set_opacity_rule(not enabled)
	apply_kitty_opacity()
end

function M.toggle()
	enabled = not enabled
	state.set_bool(key, enabled)
	apply()

	local message = enabled and "Focus Mode ON" or "Focus Mode OFF"
	local icon = enabled and "view-conceal" or "view-reveal"
	osd.show(message, icon)
end

apply()

return M
