-- Monitors
local monitor1 = "desc:LG Electronics LG ULTRAGEAR 507NTVSPB847"
local monitor2 = "desc:LG Electronics LG ULTRAGEAR 307MAPN9MV80"
local monitor3 = "desc:AU Optronics 0x23ED"

hl.monitor({ output = monitor1, mode = "2560x1440@60", position = "0x0", scale = 1 })
hl.monitor({ output = monitor2, mode = "2560x1440@120", position = "2560x0", scale = 1 })
hl.monitor({ output = monitor3, mode = "1920x1080@60", position = "5120x360", scale = 1 })

-- Workspaces
hl.workspace_rule({ workspace = "1", monitor = monitor1, persistent = true, default = true })
hl.workspace_rule({ workspace = "2", monitor = monitor2, persistent = true, default = true })
hl.workspace_rule({ workspace = "3", monitor = monitor3, persistent = true, default = true })

-- GlobalProtect VPN panel closes itself when it loses focus
hl.window_rule({
    name = "globalprotect-windowrules",
    match = {
        class = "PanGPUI"
    },
    float = true,
    dim_around = true
})
