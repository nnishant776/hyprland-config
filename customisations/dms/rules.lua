-- DMS animates its own surfaces (control center, launcher, popouts, notifications); Hyprland's
-- layer animations on top of them only delay them
hl.layer_rule({
    name = "dms-no-anim",
    match = { namespace = "^dms:" },
    no_anim = true,
})
