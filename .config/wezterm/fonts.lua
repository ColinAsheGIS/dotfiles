local wezterm = require("wezterm")

M = {}

-- all around good
M.jetbrains = {
	font = wezterm.font("JetBrainsMono Nerd Font"),
	size = 12,
}

-- Also all around good + more unique
M.proto = {
	font = wezterm.font("0xProto Nerd Font"),
	size = 12,
}

-- straight up goofy
M.daddy_time = {
	font = wezterm.font("DaddyTimeMono Nerd Font"),
	size = 12,
}

function M.set_font(config, font_table)
	config.font = font_table.font
	config.font_size = font_table.size
end

return M
