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

local function preferred_resolution(monitor)
	for _, available in ipairs(monitor.available_modes) do
		if available.preferred then
			return string.format("%dx%d", available.width, available.height)
		end
	end
end

function M.toggle()
	index = index % #modes + 1
	mode = modes[index].name
	state.set(key, mode)
	apply_external()

	local option = modes[index]
	osd.show(display_label .. option.label, option.icon)
end

-- match internal resolution to external preferred mode, or restore internal preferred
function M.toggle_external_mode()
	local internal_monitor = hl.get_monitor(internal)
	if not internal_monitor then
		return
	end

	local external_monitor
	for _, monitor in ipairs(hl.get_monitors({ all = true })) do
		if monitor.name ~= internal and monitor.enabled then
			external_monitor = monitor
			break
		end
	end

	local external_resolution = external_monitor and preferred_resolution(external_monitor)
	local current_resolution = string.format("%dx%d", internal_monitor.width, internal_monitor.height)
	local target = external_resolution ~= current_resolution and external_resolution
	local label = target or preferred_resolution(internal_monitor) or "Preferred"

	hl.monitor({ output = internal, mode = target or "preferred" })
	osd.show(display_label .. label, "video-display")
end

apply_external()

return M
