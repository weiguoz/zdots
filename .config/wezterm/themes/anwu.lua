local term = require("wezterm")
local utils = dofile(term.config_dir .. "/" .. "lib/utils.lua")

local config = {
    color_scheme = utils.scheme_light_or_dark(term, "Whimsy", "Catppuccin Mocha"),

    default_cursor_style = "BlinkingBar", -- SteadyBlock, BlinkingBlock, SteadyUnderline, BlinkingUnderline, SteadyBar, and BlinkingBar

    hide_tab_bar_if_only_one_tab = true,
    window_padding = { left = 1, right = 1, top = 0, bottom = 1 },
}

return config
