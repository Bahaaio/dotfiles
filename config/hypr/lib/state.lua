-- simple file-backed state store for Hyprland modules.
-- state lives in ~/.config/hypr/state/<key> (gitignored).

local M = {}

local state_dir = (os.getenv("HOME") or ".") .. "/.config/hypr/state"
local dir_ready = false

local function ensure_dir()
	if not dir_ready then
		os.execute("mkdir -p '" .. state_dir:gsub("'", "'\\''") .. "'")
		dir_ready = true
	end
end

local function path_for(key)
	return state_dir .. "/" .. key
end

function M.get(key, default)
	local file = io.open(path_for(key), "r")
	if not file then
		return default
	end

	local value = file:read("*l")
	file:close()
	return value or default
end

function M.set(key, value)
	ensure_dir()

	local file = io.open(path_for(key), "w")
	if not file then
		return false
	end

	file:write(tostring(value), "\n")
	file:close()
	return true
end

function M.get_bool(key, default)
	local value = M.get(key, nil)
	if value == nil then
		return default
	end

	return value == "true"
end

function M.set_bool(key, value)
	return M.set(key, value and "true" or "false")
end

return M
