local wezterm = require("wezterm")

local colors = {
	base = "#232136",
	surface = "#2a273f",
	overlay = "#393552",
	muted = "#6e6a86",
	text = "#e0def4",
	love = "#eb6f92",
	gold = "#f6c177",
	rose = "#ebbcba",
	pine = "#31748f",
	foam = "#9ccfd8",
	iris = "#c4a7e7",
	highlight_low = "#2a283e",
	highlight_med = "#44415a",
	highlight_high = "#56526e",
}

local Tab = {}

local function get_process_icon(tab)
	local PROCESS_ICONS = {
		["docker"] = {
			{ Foreground = { Color = colors.iris } },
			{ Text = "󰡨" },
		},
		["nvim"] = {
			{ Foreground = { Color = colors.foam } },
			{ Text = "" },
		},
		["zsh"] = {
			{ Foreground = { Color = colors.pine } },
			{ Text = "" },
		},
		["bash"] = {
			{ Foreground = { Color = colors.pine } },
			{ Text = "" },
		},
		["node"] = {
			{ Foreground = { Color = colors.foam } },
			{ Text = "󰋘" },
		},
		["git"] = {
			{ Foreground = { Color = colors.pine } },
			{ Text = "󰊢" },
		},
		["lua"] = {
			{ Foreground = { Color = colors.iris } },
			{ Text = "" },
		},
	}

	local process_name = string.gsub(tab.active_pane.foreground_process_name, "(.*[/\\])(.*)", "%2")

	if PROCESS_ICONS[process_name] then
		return PROCESS_ICONS[process_name]
	elseif process_name == "" then
		return {
			{ Foreground = { Color = colors.love } },
			{ Text = "󰌾" },
		}
	else
		return {
			{ Foreground = { Color = colors.iris } },
			{ Text = string.format("[%s]", process_name) },
		}
	end
end

local function get_cwd(tab)
	local cwd_uri = tab.active_pane.current_working_dir

	if cwd_uri then
		local cwd = ""
		if type(cwd_uri) == "userdata" then
			cwd = cwd_uri.file_path
		else
			cwd_uri = cwd_uri:sub(8)
			local slash = cwd_uri:find("/")
			if slash then
				cwd = cwd_uri:sub(slash):gsub("%%(%x%x)", function(hex)
					return string.char(tonumber(hex, 16))
				end)
			end
		end

		if cwd == os.getenv("HOME") then
			return "~"
		end

		return string.match(cwd, "[^/]+$")
	end
end

function Tab.setup(config)
	config.tab_bar_at_bottom = false
	config.use_fancy_tab_bar = false
	config.show_new_tab_button_in_tab_bar = false
	config.tab_max_width = 50
	config.hide_tab_bar_if_only_one_tab = true

	wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
		local is_active = tab.is_active
		local bg = is_active and colors.highlight_high or colors.overlay
		local fg = is_active and colors.text or colors.muted
		local icon = get_process_icon(tab)

		local segments = {
			{ Text = " " },
			{ Foreground = { Color = bg } },
			{ Text = "" },
			{ Background = { Color = bg } },
			{ Foreground = { Color = fg } },
			{ Text = " " },
			{ Text = string.format("%d", tab.tab_index + 1) },
			{ Text = " " },
		}

		for _, item in ipairs(icon) do
			segments[#segments + 1] = item
		end

		segments[#segments + 1] = { Foreground = { Color = fg } }
		segments[#segments + 1] = { Text = " " }
		segments[#segments + 1] = { Text = get_cwd(tab) or "" }
		segments[#segments + 1] = { Text = " " }
		segments[#segments + 1] = { Foreground = { Color = bg } }
		segments[#segments + 1] = { Text = "" }

		return wezterm.format(segments)
	end)
end

return Tab
