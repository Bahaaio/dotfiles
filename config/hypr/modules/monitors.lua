-- https://wiki.hypr.land/configuring/core/monitors/

local config = require("settings.values").monitors
local state = require("lib.state")
local osd = require("lib.osd")

local M = {}

local internal = config.internal
local key = "monitor_mode"

hl.monitor({
	output = internal,
	mode = "preferred",
	position = "auto",
	scale = config.internal_scale,
})

local mode = state.get(key)
if mode ~= "mirror" and mode ~= "extend" then
	mode = config.default_mode
end

local function apply_external(monitor)
	hl.monitor({
		output = monitor.name,
		mode = "preferred",
		position = "auto",
		scale = "auto",
		mirror = mode == "mirror" and internal or "",
	})
end

local function apply_external_monitors()
	for _, monitor in ipairs(hl.get_monitors()) do
		if monitor.name ~= internal then
			apply_external(monitor)
		end
	end
end

function M.toggle()
	mode = mode == "mirror" and "extend" or "mirror"
	state.set(key, mode)
	apply_external_monitors()

	local message = mode == "mirror" and "Display: Mirror" or "Display: Extend"
	local icon = mode == "mirror" and "view-mirror-symbolic" or "video-display-symbolic"
	osd.show(message, icon)
end

hl.on("monitor.added", function()
	apply_external_monitors()
end)

hl.on("hyprland.start", function()
	apply_external_monitors()
end)

apply_external_monitors()

return M
