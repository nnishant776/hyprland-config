local cfg = require('config')

require('customisations.dms.rules')
require('customisations.dms.binds-user')

-- What DMS generates in ~/.config/hypr/dms/, loaded only for the areas it controls
-- (ui.customShells.control in config.lua, flipped in runtime.lua). Hyprland watches every file
-- it loads, so each DMS rewrite (dark/light toggle, a settings change) reloads the config.
for _, area in ipairs({ "colors", "layout", "windowrules" }) do
    if cfg.shellControls(area) then
        pcall(require, 'dms.' .. area)
    end
end

-- DMS's colors arrive flat: give them ui.color.border_style
if cfg.shellControls("colors") then
    require('modules.ui.color').restyle()
end

require('customisations.dms.gtk')
