-- GlobalProtect VPN panel closes itself when it loses focus
hl.window_rule({
    name = "globalprotect-windowrules",
    match = {
        class = "PanGPUI"
    },
    float = true,
    dim_around = true
})
