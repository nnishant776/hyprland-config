-- Hyprland rules Noctalia's documentation asks for (docs/user/compositor-settings/hyprland.mdx)

-- Noctalia animates its own surfaces; Hyprland's layer animations on top of them glitch, such as
-- a panel tearing when it reopens while still closing
local SURFACES = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$"

hl.layer_rule({
    name = "noctalia-no-anim",
    match = { namespace = SURFACES },
    no_anim = true,
})

hl.layer_rule({
    name = "noctalia-blur",
    match = { namespace = SURFACES },
    ignore_alpha = 0.5,
    blur = true,
    blur_popups = true,
})

hl.window_rule({
    name = "noctalia-settings",
    match = { class = "^(dev\\.noctalia\\.Noctalia)$" },
    float = true,
    size = "monitor_w*0.5625 monitor_h*0.85",
})
