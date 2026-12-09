local M = {}

function M.setup(o)
    require('modules.ui.layout').setup(o)
    require('modules.ui.window').setup(o)
    require('modules.ui.cursor').setup(o)
    require('modules.ui.decorations').setup(o)
    require('modules.ui.animations').setup(o)
    require('modules.ui.misc').setup(o)
    require('modules.ui.workspace').setup(o)
    -- Last, so the border colors aren't overwritten by the modules above
    require('modules.ui.color').setup(o)
    -- After color, whose scheme changes repoint the terminal themes
    require('modules.ui.terminal').setup(o)
end

return M
