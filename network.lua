-- network.lua
local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")

local UPDATE_INTERVAL = 2 -- seconds

local network_widget = wibox.widget {
    widget = wibox.widget.textbox,
    text = "",
}

local prev_rx, prev_tx = nil, nil

local function human_rate(bytes_per_sec)
    if bytes_per_sec >= 1024 * 1024 then
        return string.format("%.1fMB/s", bytes_per_sec / (1024 * 1024))
    elseif bytes_per_sec >= 1024 then
        return string.format("%.0fKB/s", bytes_per_sec / 1024)
    else
        return string.format("%.0fB/s", bytes_per_sec)
    end
end

local function update_network()
    -- Same default-route interface detection as the dwm status script.
    awful.spawn.easy_async_with_shell(
        [[iface="$(ip -o -4 route show default 2>/dev/null | awk '{print $5}' | head -n1)"
          if [ -n "$iface" ] && [ -r "/sys/class/net/$iface/statistics/rx_bytes" ]; then
              echo "$iface"
              cat "/sys/class/net/$iface/statistics/rx_bytes"
              cat "/sys/class/net/$iface/statistics/tx_bytes"
          fi]],
        function(stdout)
            local iface, rx, tx = stdout:match("(%S+)\n(%d+)\n(%d+)")
            rx, tx = tonumber(rx), tonumber(tx)

            if not iface or not rx then
                network_widget:set_text("")
                prev_rx, prev_tx = nil, nil
                return
            end

            if prev_rx and prev_tx then
                local down = (rx - prev_rx) / UPDATE_INTERVAL
                local up = (tx - prev_tx) / UPDATE_INTERVAL
                network_widget:set_text(
                    string.format("↓%s ↑%s", human_rate(down), human_rate(up))
                )
            end

            prev_rx, prev_tx = rx, tx
        end
    )
end

gears.timer {
    timeout   = UPDATE_INTERVAL,
    call_now  = true,
    autostart = true,
    callback  = update_network,
}

return network_widget
