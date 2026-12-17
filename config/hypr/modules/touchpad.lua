-- https://wiki.hypr.land/configuring/core/devices/

local config = require("settings.values").touchpad
local state = require("lib.state")
local osd = require("lib.osd")

local M = {}

local key = "touchpad_enabled"
local enabled = state.get_bool(key, config.enabled)

local function is_touchpad(device)
	return device.type == "pointer" and device.name:lower():find("touchpad", 1, true) ~= nil
end

local function apply_touchpads(enabled)
	for _, device in ipairs(hl.get_devices()) do
		if is_touchpad(device) then
			hl.device({ name = device.name, enabled = enabled })
		end
	end
end

-- devices may not be enumerated yet when the config is first loaded
hl.on("hyprland.start", function()
	apply_touchpads(enabled)
end)

function M.toggle()
	enabled = not enabled
	state.set_bool(key, enabled)
	apply_touchpads(enabled)

	local message = enabled and "Touchpad ON" or "Touchpad OFF"
	local icon = enabled and "input-touchpad" or "touchpad-disabled"
	osd.show(message, icon)
end

apply_touchpads(enabled)

return M
