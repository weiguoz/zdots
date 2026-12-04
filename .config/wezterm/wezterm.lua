local confd = require("wezterm").config_dir .. "/"
local utils = dofile(confd .. "./lib/utils.lua")

local themes = { "henry", "xy", "anwu", "w7u" }
local selected_theme = themes[(tonumber(os.date("%d")) % #themes) + 1]
local theme = dofile(confd .. "themes/" .. selected_theme .. ".lua")
local common_theme = dofile(confd .. "./themes/common.lua")

local apply_custom_keys = dofile(confd .. "./custom_keys.lua")

return apply_custom_keys(utils.merge(common_theme, theme))
