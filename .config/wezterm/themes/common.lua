local term = require 'wezterm'

return {
    initial_cols = 120,
    initial_rows = 40,

    font = term.font_with_fallback({
        "Maple Mono NF CN",
        "JetBrains Mono",
    }),
    font_size = 16,

    cursor_blink_rate = 1500,
}
