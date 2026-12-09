-- Terminal themes. Each terminal in ui.color.terminals includes one file that this module writes:
-- it points at the running shell's theme files for that terminal (terminalThemes in the shell's
-- ui.customShells.variantRegistry entry), or, when the shell has none, at the palette's theme for
-- the current scheme, repointed on every scheme change. With neither, the file is left empty and
-- the terminal keeps its default colors.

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

--- The theme files given as a path or a list of paths, keeping those that exist
local function existing(paths)
    local found = {}
    for _, path in ipairs(type(paths) == "table" and paths or { paths }) do
        if exists(path) then
            table.insert(found, path)
        end
    end
    return found
end

--- Points the terminal's file at the theme files, and reloads the terminal if that changed it
local function point(terminal, themes)
    local content = #themes > 0 and terminal.import(themes) or ""
    if require('customisations.gtk').write_if_changed(expand(terminal.file), content) and terminal.reload then
        hl.exec_cmd(terminal.reload)
    end
end

function M.setup(opts)
    local shells = opts.ui.customShells
    local shell = shells.variantRegistry[shells.variant or ""] or {}
    local palette_name = opts.ui.color.palette

    for name, terminal in pairs(opts.ui.color.terminals or {}) do
        local shell_themes = existing((shell.terminalThemes or {})[name] or {})
        if #shell_themes > 0 then
            -- The shell rewrites its themes on each scheme change, and reloads the terminal
            point(terminal, shell_themes)
        else
            local themes = terminal.palettes[palette_name] or {}
            require('modules.ui.color').on_scheme_change(function(scheme)
                local theme = themes[scheme] or themes.dark
                point(terminal, theme and existing(terminal.theme:format(theme)) or {})
            end)
        end
    end
end

return M
