-- https://wiki.hypr.land/configuring/core/animations/

local config = require("settings.values").animations

hl.config({ animations = { config } })

hl.curve("smoothOut", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("smoothIn", { type = "bezier", points = { { 0.7, 0 }, { 0.84, 0 } } })
hl.curve("snappy", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "smoothOut" })
hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "smoothOut" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.5, spring = "easy" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, spring = "easy", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.5, bezier = "smoothOut", style = "popin 85%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.5, bezier = "smoothOut" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3.5, bezier = "smoothOut" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "snappy" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.5, bezier = "smoothOut" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "smoothOut", style = "slide" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 3, bezier = "smoothIn", style = "slide" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 3, bezier = "smoothOut" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 3, bezier = "smoothIn" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "smoothOut" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "snappy" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "snappy" })
