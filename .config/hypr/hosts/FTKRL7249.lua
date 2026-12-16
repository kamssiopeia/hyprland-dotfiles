-- GlobalProtect VPN panel closes itself when it loses focus
hl.window_rule({
    name = "globalprotect-windowrules",
    match = {
        class = "PanGPUI"
    },
    stay_focused = true
})
