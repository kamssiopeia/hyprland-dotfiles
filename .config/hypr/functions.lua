local M = {}

-- Focuses the leftmost, middle or rightmost monitor, regardless of which monitors are connected.
-- Monitors are ordered by their horizontal position on the desk.
---@param position "left"|"middle"|"right"
function M.focus_monitor(position)
    local monitors = hl.get_monitors()
    table.sort(monitors, function(a, b) return a.x < b.x end)

    local index = ({ left = 1, middle = math.ceil(#monitors / 2), right = #monitors })[position]
    hl.dispatch(hl.dsp.focus({ monitor = monitors[index].name }))
end

-- Loads hosts/${hostname}.lua, where ${hostname} is read from /etc/hostname.
-- The file is optional and skipped when missing, so each machine can have its own overrides.
function M.load_host_config()
    local hostname_file = io.open("/etc/hostname")
    local hostname = hostname_file and hostname_file:read("*l") or ""
    if hostname_file then hostname_file:close() end

    local host_ok, host_err = pcall(require, "hosts/" .. hostname)
    if not host_ok and not tostring(host_err):find("not found", 1, true) then
        error(host_err)
    end
end

return M
