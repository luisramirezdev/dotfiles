local wezterm = require("wezterm")
local theme = require("theme")
local keys = require("keys")
local fonts = require("fonts")

-- ====================================================================
-- Configuración Estética de las Tabs (Estilo Catppuccin Mocha Elegante)
-- ====================================================================
local mocha = {
	tab_bar = "transparent",      -- Permite ver el gradiente y el blur al 100%
	active_tab = { bg = "#c4a7e7", fg = "#11111b" },
	inactive_tab = { bg = "#313244", fg = "#cdd6f4" },
	inactive_tab_hover = { bg = "#45475a", fg = "#cdd6f4" },
}

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local background = mocha.inactive_tab.bg
	local foreground = mocha.inactive_tab.fg

	if tab.is_active then
		background = mocha.active_tab.bg
		foreground = mocha.active_tab.fg
	elseif hover then
		background = mocha.inactive_tab_hover.bg
		foreground = mocha.inactive_tab_hover.fg
	end

	-- Limpiar y formatear el título de la pestaña
	local title = tab.active_pane.title or "main"
	if title == "" or string.find(title, "wsl") or string.find(title, "zsh") or string.find(title, "bash") then
		title = "main"
	end
	
	-- El secreto del diseño: cápsula limpia con padding interno
	return {
		{ Background = { Color = "transparent" } },
		{ Foreground = { Color = background } },
		{ Text = "" },
		{ Background = { Color = background } },
		{ Foreground = { Color = foreground } },
		{ Text = " " .. title .. " " },
		{ Background = { Color = "transparent" } },
		{ Foreground = { Color = background } },
		{ Text = "" },
		{ Background = { Color = "transparent" } },
		{ Text = "   " }, -- Espacio de separación entre una pestaña y otra
	}
end)

-- Crear el aire/espacio de separación debajo de toda la barra de pestañas
wezterm.on("update-status", function(window, pane)
	-- Inyectamos una línea vacía invisible en la barra que empuja la terminal hacia abajo
	window:set_left_status(" ")
	window:set_right_status("\n") 
end)

-- ====================================================================
-- Configuración Principal de WezTerm
-- ====================================================================
local config = {
	enable_wayland = false,
	pane_focus_follows_mouse = false,
	warn_about_missing_glyphs = false,
	show_update_window = false,
	check_for_updates = false,
	window_decorations = "RESIZE",
	window_close_confirmation = "NeverPrompt",
	
	-- Padding de la ventana de la terminal
	window_padding = {
		left = 12,
		right = 12,
		top = 12,
		bottom = 12,
	},
	enable_kitty_keyboard = true,

	-- BARRA NATIVA ESTILIZADA
	enable_tab_bar = false,
	use_fancy_tab_bar = false, 
	tab_bar_at_bottom = false,
	status_update_interval = 1000,

	initial_cols = 100,
	initial_rows = 25,

	inactive_pane_hsb = {
		saturation = 1.0,
		brightness = 0.75,
	},
	enable_scroll_bar = false,
	window_background_opacity = 0.80,
	macos_window_background_blur = 30,
	window_background_gradient = {
		colors = { "#232136", "#2a283e" },
		orientation = "Vertical",
		interpolation = "Linear",
		blend = "Rgb",
	},

	-- Quitar las líneas y bordes grises por defecto que ensucian el diseño
	colors = {
		status_bar = {
			background = "transparent",
			border_color = "transparent",
		},
		tab_bar = {
			background = "transparent",
			inactive_tab_edge = "transparent",
		},
	},

	hyperlink_rules = {
		{
			regex = "\\b\\w+://[\\w.-]+:[0-9]{2,15}\\S*\\b",
			format = "$0",
		},
		{
			regex = "\\b\\w+://[\\w.-]+\\.[a-z]{2,15}\\S*\\b",
			format = "$0",
		},
		{
			regex = [[\b\w+@[\w-]+(\.[\w-]+)+\b]],
			format = "mailto:$0",
		},
		{
			regex = [[\bfile://\S*\b]],
			format = "$0",
		},
		{
			regex = "\\b\\w+://[\\d]{1,3}(\\.[\\d]{1,3}){3}\\S*\\b",
			format = "$0",
		},
		{
			regex = [[\b[tT](\d+)\b]],
			format = "https://example.com/tasks/?t=$1",
		},
	},
}

fonts.setup(config)
theme.setup(config)
keys.setup(config)

table.insert(config.keys, {
	key = "s",
	mods = "CMD",
	action = wezterm.action({ SendKey = { key = "s", mods = "CTRL" } }),
})

return config