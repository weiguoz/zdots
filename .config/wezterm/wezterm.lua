local confd = require("wezterm").config_dir .. "/"
local utils = dofile(confd .. "./lib/utils.lua")

local theme_names = { "anwu", "xy", "henry", "w7u" }
local selected_theme_name = theme_names[(tonumber(os.date("%d")) % #theme_names) + 1]
local selected_theme = dofile(confd .. "themes/" .. selected_theme_name .. ".lua")
local common_theme = dofile(confd .. "./themes/common.lua")

local apply_custom_keys = dofile(confd .. "./custom_keys.lua")

return apply_custom_keys(utils.merge(common_theme, selected_theme))
