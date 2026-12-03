local term = require 'wezterm'

term.on('gui-startup', function(_)
    local preset_cols = 120
    local preset_rows = 30
    local pixel_width = preset_cols * 9   -- 期望像素宽度
    local pixel_height = preset_rows * 18   -- 期望像素高度

    local screen = term.gui.screens().main
    local x = screen.x + (screen.width - pixel_width) * 4 / 7
    local y = screen.y + (screen.height - pixel_height) * 4 / 7

    term.mux.spawn_window({
        position = { x = x, y = y },
        width    = preset_cols,
        height   = preset_rows,
    })
end)
