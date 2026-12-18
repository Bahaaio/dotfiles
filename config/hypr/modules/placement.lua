local last_normal_name = hl.get_active_workspace() and hl.get_active_workspace().name

-- special have prefix special:<name>
local function is_special(workspace)
	return workspace and workspace.name and workspace.name:match("^special:")
end

-- track regular workspace changes
hl.on("workspace.active", function(workspace)
	if not is_special(workspace) then
		-- store the last normal workspace name
		last_normal_name = workspace and workspace.name
	end
end)

-- windows explicitly assigned to their matching special workspace stay there
local function belongs_to_special(window, workspace)
	local name = is_special(workspace) and workspace.name:match("^special:(.+)$")
	return name and window.class and window.class:lower() == name:lower()
end

-- keep other new windows from opening on an active special workspace
hl.on("window.open", function(window)
	if is_special(window.workspace) and not belongs_to_special(window, window.workspace) and last_normal_name then
		hl.dispatch(hl.dsp.window.move({ window = window, workspace = last_normal_name }))
	end
end)
