local M = {}

function M.show(message, icon)
	hl.exec_cmd(string.format("swayosd-client --custom-message %q --custom-icon %q", message, icon))
end

return M
