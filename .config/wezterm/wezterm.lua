-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Allow option key for composition
config.send_composed_key_when_left_alt_is_pressed = true
config.send_composed_key_when_right_alt_is_pressed = false

-- disable bell
config.audible_bell = "Disabled"

-- color scheme
-- local theme = wezterm.plugin.require("https://github.com/neapsix/wezterm").moon
-- config.colors = theme.colors()
-- config.window_frame = theme.window_frame()
config.color_scheme = "Catppuccin Mocha"

-- fonts
local fonts = require("fonts") -- add new fonts in this module
fonts.set_font(config, fonts.jetbrains)

-- backgrounds
-- local backgrounds = require("backgrounds") -- add new background images in this module
-- backgrounds.rotating_backgrounds()
-- wezterm.time.call_after(300, backgrounds.rotating_backgrounds())

-- decorations (no decorations pls)
config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.enable_scroll_bar = false

print(os.getenv("TERM_PROGRAM"))
-- multiplex outside of tmux
-- if os.getenv("TERM_PROGRAM") == "WezTerm" then
local multiplex = require("multiplex")
config.leader = multiplex.leader
config.enable_tab_bar = multiplex.enable_tab_bar
config.hide_tab_bar_if_only_one_tab = multiplex.hide_tab_bar_if_only_one_tab
config.keys = multiplex.keys
-- end

-- config.background = {
-- 	{
-- 		source = {
-- 			File = {
-- 				path = "/Users/colin/.config/wezterm/term_background_images/demon_slayer1.png",
-- 			},
-- 		},
-- 		hsb = { brightness = 0.05 },
-- 	},
-- }
wezterm.on("gui-startup", function()
	wezterm.log_info("Doing a gui huh")
	-- config.background = { backgrounds.image_list[1] }
	-- config.background = {}
	wezterm.reload_configuration()
end)

-- and finally, return the configuration to wezterm
return config
