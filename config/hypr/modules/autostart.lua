-- https://wiki.hypr.land/configuring/core/autostart/

local function run(app, rules)
	hl.exec_cmd("uwsm-app -- " .. app, rules)
end

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprlock")

	run("hyprpaper")
	run("waybar")
	run("hypridle")
	run("hyprsunset")
	run("dunst")
	run("swayosd-server")
	run("copyq --start-server")
	run("elephant")
	run("walker --gapplication-service")
	run("waytator --gapplication-service")
	run("~/.config/hypr/scripts/battery-osd.sh")

	-- applications
	run("zen", { workspace = "1 silent" })
	run("kitty -e tmux new -A -s dev", { workspace = "2 silent" })
	run("ticktick", { workspace = "5 silent" })
	-- run("zapfast")

	-- special workspaces
	run("kitty --class scratch -e tmux new -A -s scratch")
	run("kitty --class btop -e btop")
end)
