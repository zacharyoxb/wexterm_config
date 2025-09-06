local wezterm = require("wezterm")
local config = wezterm.config_builder()
local action = wezterm.action

config.font = wezterm.font({
	family = "JetBrains Mono",
	weight = "Medium",
	harfbuzz_features = { "calt=0", "clig=0", "liga=0" },
})
config.font_size = 14.0
config.line_height = 1.0

config.keys = {
	-- tab shortcut for tab 2 doesn't work otherwise
	{
		key = '"',
		mods = "CTRL|SHIFT",
		action = action.ActivateTab(1),
	},
}

return config
