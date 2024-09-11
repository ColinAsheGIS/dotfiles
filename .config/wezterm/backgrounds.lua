local wezterm = require("wezterm")

M = {}

local img_dir = "/Users/colin/.config/wezterm/term_background_images/"

local function make_term_img(fname, brightness)
	return {
		source = {
			File = {
				path = img_dir .. fname,
			},
		},
		hsb = { brightness = (brightness or 0.05) },
	}
end

M.image_list = {
	make_term_img("demon_slayer1.png"),
	make_term_img("fantasy_treelib.png"),
	-- make_term_img("valley_of_the_end1.png", 0.01),
	-- make_term_img("dnd1.png", 0.01),
}

-- function M.init_set_background(config)
-- 	config.background = M.image_list[#M.image_list]
-- wezterm.GLOBAL.parse_count = (wezterm.GLOBAL.parse_count or 0) + 1
-- local window = wezterm.gui.gui_windows()[1]
-- window:set_config_overrides({ background = { M.image_list[(wezterm.GLOBAL.parse_count % #M.image_list) + 1] } })
-- wezterm.reload_configuration()
-- end

function M.rotating_backgrounds()
	return function()
		wezterm.GLOBAL.parse_count = (wezterm.GLOBAL.parse_count or 0) + 1
		local window = wezterm.gui.gui_windows()[1]
		window:set_config_overrides({ background = { M.image_list[(wezterm.GLOBAL.parse_count % #M.image_list) + 1] } })
		wezterm.reload_configuration()
	end
end

return M
