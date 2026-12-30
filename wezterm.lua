-- Pull in the wezterm API
local wezterm                = require("wezterm")

font_antialias               = 'Greyscale'

local config                 = wezterm.config_builder()

config.window_decorations    = "RESIZE"
config.font                  = wezterm.font(
    "SauceCodePro Nerd Font Mono",
    {
        weight  = "Regular",
        stretch = 'Normal',
        style   = Normal
    }
)
config.font_size             = 12.0
config.default_cwd           = ".\\source\\repos"
config.default_prog          = { "powershell.exe", "-nologo" }

--cursor
config.default_cursor_style  = "BlinkingBlock"
config.cursor_blink_rate     = 500
config.cursor_blink_ease_out = "Constant"
config.cursor_blink_ease_in  = "Constant"


math.randomseed(os.time())
local config_dir = wezterm.config_dir
local image_dir = config_dir .. "/images"

local images = {}

for _, file in ipairs(wezterm.read_dir(image_dir)) do
    if file:match("%.png$") or
        file:match("%.jpg$") or
        file:match("%.jpeg$") or
        file:match("%.webp$") then
        table.insert(images, file)
    end
end

config.window_background_opacity = 1.0
config.colors = {
    background = "#212121",
    -- Same as Gruvbox Material, except bright black (the first entry): the scheme's
    -- #3c3836 is unreadable here, and PowerShell uses it for -arg / --arg.
    brights = {
        "#a89984", "#ea6962", "#a9b665", "#d8a657",
        "#7daea3", "#d3869b", "#89b482", "#d4be98",
    },
}


config.color_scheme = "Gruvbox Material (Gogh)"



return config
