-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

config.default_prog = { "C:/Users/mourazos/scoop/shims/pwsh.exe" }

config.prefer_egl = true

config.color_scheme = "Tokyo Night"

config.font = wezterm.font("FantasqueSansM Nerd Font")

config.font_size = 16

local mux = wezterm.mux
wezterm.on("gui-attached", function(domain)
	-- maximize all displayed windows on startup
	local workspace = mux.get_active_workspace()
	for _, window in ipairs(mux.all_windows()) do
		if window:get_workspace() == workspace then
			window:gui_window():maximize()
		end
	end
end)

-- Translucency

-- config.window_background_opacity = 0.85

return config
