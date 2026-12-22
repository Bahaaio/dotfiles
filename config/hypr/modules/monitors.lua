-- https://wiki.hypr.land/configuring/core/monitors/

local config = require("settings.values").monitors
local state = require("lib.state")
local osd = require("lib.osd")

local M = {}

local key = "monitor_mode"
local internal = config.internal

local display_label = "Display: "
local modes = {
	{ name = "mirror", label = "Mirror", icon = "view-mirror" },
	{ name = "extend", label = "Extend", icon = "video-joined-displays" },
	{ name = "off", label = "Off", icon = "video-single-display" },
}

local function mode_index(name)
	for i, option in ipairs(modes) do
		if option.name == name then
			return i
		end
	end
end

hl.monitor({
	output = internal,
	mode = "preferred",
	position = "auto",
	scale = config.internal_scale,
})

local index = mode_index(state.get(key)) or mode_index(config.default_mode) or 1
local mode = modes[index].name

local function apply_external()
	hl.monitor({
		output = "",
		disabled = mode == "off",
		mode = "preferred",
		position = "auto",
		scale = "auto",
		mirror = mode == "mirror" and internal or "",
	})
end

function M.toggle()
	index = index % #modes + 1
	mode = modes[index].name
	state.set(key, mode)
	apply_external()

	local option = modes[index]
	osd.show(display_label .. option.label, option.icon)
end

apply_external()

return M
