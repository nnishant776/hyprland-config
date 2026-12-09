-- Terminal themes. Each terminal in ui.color.terminals imports one file that this module writes:
-- it points at the running shell's theme for that terminal (terminalThemes in the shell's
-- ui.customShells.variantRegistry entry), or, when the shell has none, at the palette's theme
-- for the current scheme, repointed on every scheme change.

local M = {}

local function expand(path)
    return (path:gsub("^~", os.getenv("HOME") or ""))
end

local function exists(path)
    local f = io.open(expand(path), "r")
    if f then
        f:close()
    end
    return f ~= nil
end

--- Points the terminal's imported file at a theme
local function point(terminal, theme)
    require('customisations.gtk').write_if_changed(expand(terminal.file), terminal.import:format(theme))
end

function M.setup(opts)
    local shells = opts.ui.customShells
    local shell = shells.variantRegistry[shells.variant or ""] or {}
    local palette_name = opts.ui.color.palette

    for name, terminal in pairs(opts.ui.color.terminals or {}) do
        local shell_theme = (shell.terminalThemes or {})[name]
        if shell_theme and exists(shell_theme) then
            -- The shell rewrites its theme on each scheme change
            point(terminal, shell_theme)
        else
            local themes = terminal.palettes[palette_name]
            if themes then
                require('modules.ui.color').on_scheme_change(function(scheme)
                    point(terminal, terminal.theme:format(themes[scheme] or themes.dark))
                end)
            end
        end
    end
end

return M
