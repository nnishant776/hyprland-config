local cfg = require('config')

require('customisations.noctalia.rules')
require('customisations.noctalia.binds-user')

-- What Noctalia generates, loaded only for the areas it controls (ui.customShells.control in
-- config.lua, flipped in runtime.lua): its hyprland template writes ~/.config/hypr/noctalia.lua
-- (module `noctalia`) on every palette change, and Hyprland watches every file it loads, so each
-- rewrite (dark/light toggle) reloads the config. Noctalia generates no layout or window rules.
if cfg.shellControls("colors") then
    local ok, theme = pcall(require, 'noctalia')
    if ok and type(theme) == "table" and theme.apply_theme then
        theme.apply_theme()
        -- Noctalia's colors arrive flat: give them ui.color.border_style
        require('modules.ui.color').restyle()
    end
end

require('customisations.noctalia.gtk')
