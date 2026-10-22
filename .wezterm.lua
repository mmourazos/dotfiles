-- Pull in  the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration
local config = wezterm.config_builder()

-- This will allow us to invoque actions from the wezterm API
local act = wezterm.action

-- Configuration begins here

-- Configuración del tema de color
config.color_scheme = "Tokyo Night"

-- Configuración transparencia de la ventana
config.window_background_opacity = 0.85

-- Configuración de la fuente 000 111 lll
-- config.font = wezterm.font("Hack")
config.font = wezterm.font("FantasqueSansM Nerd Font")
-- config.font = wezterm.font("JetBrains Mono")
config.font_size = 19

-- Seleccionar pwsh como shell a ejecutar
-- config.default_prog = { "C:/Program Files/PowerShell/7/pwsh.exe" }
-- Seleccionar nushell como shell a ejecutar
config.default_prog = { "C:\\Program Files\\nu\\bin\\nu.exe" }
config.window_background_opacity = 0.85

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

-- In theory making this more fluid.

max_fps = 120

-- Open new tabs in the same directory

wezterm.on("new-tab", function(window, pane)
	local cwd = pane:get_current_working_dir()
	if cwd then
		window:perform_action(wezterm.action.SpawnCommandInNewTab({ cwd = cwd }), pane)
	end
end)

-- Configuración de atajos para reordenar tabs
config.keys = {
	-- Move current tab left or right with SHIFT|ALT + + or -
	{ key = "+", mods = "CTRL|ALT", action = act.MoveTabRelative(1) },
	{ key = "-", mods = "CTRL|ALT", action = act.MoveTabRelative(-1) },

	-- Move current tab to a specific index (0 to 7) with CTRL|ALT + number
	{ key = "1", mods = "CTRL|ALT", action = act.MoveTab(0) },
	{ key = "2", mods = "CTRL|ALT", action = act.MoveTab(1) },
	{ key = "3", mods = "CTRL|ALT", action = act.MoveTab(2) },
}

-- Configuration ends here

return config
