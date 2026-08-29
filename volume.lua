-- volume.lua
local awful = require("awful")
local gears = require("gears")
local wibox = require("wibox")

local UPDATE_INTERVAL = 2 -- seconds
local STEP = "5%"

local volume_widget = wibox.widget {
    widget = wibox.widget.textbox,
    text = "",
}

local function update_volume()
    awful.spawn.easy_async_with_shell(
        "pactl get-sink-volume @DEFAULT_SINK@; pactl get-sink-mute @DEFAULT_SINK@",
        function(stdout)
            local vol = stdout:match("(%d+)%%")
            local muted = stdout:match("Mute:%s*yes") ~= nil

            if not vol then
                volume_widget:set_text("")
                return
            end
            vol = tonumber(vol)

            local icon
            if muted then
                icon = "🔇"
            elseif vol == 0 then
                icon = "🔈"
            elseif vol < 50 then
                icon = "🔉"
            else
                icon = "🔊"
            end

            volume_widget:set_markup(string.format("%s <b>%s%%</b>", icon, vol))
        end
    )
end

volume_widget:buttons(gears.table.join(
    awful.button({}, 1, function() -- left click: toggle mute
        awful.spawn("pactl set-sink-mute @DEFAULT_SINK@ toggle", false)
        update_volume()
    end),
    awful.button({}, 4, function() -- scroll up: volume +
        awful.spawn("pactl set-sink-volume @DEFAULT_SINK@ +" .. STEP, false)
        update_volume()
    end),
    awful.button({}, 5, function() -- scroll down: volume -
        awful.spawn("pactl set-sink-volume @DEFAULT_SINK@ -" .. STEP, false)
        update_volume()
    end)
))

gears.timer {
    timeout   = UPDATE_INTERVAL,
    call_now  = true,
    autostart = true,
    callback  = update_volume,
}

return volume_widget
