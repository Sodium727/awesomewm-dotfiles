-- battery.lua
local awful = require("awful")
local wibox = require("wibox")
local naughty = require("naughty")
local watch = require("awful.widget.watch")

local BAT_PATH = "/sys/class/power_supply/BAT0"
local UPDATE_INTERVAL = 15 -- seconds
local LOW_BATTERY_THRESHOLD = 15 -- percent; notify once when discharging past this

local battery_widget = wibox.widget {
    widget = wibox.widget.textbox,
    text = "",
}

-- Tracks whether we've already warned for the current low-battery dip, so
-- the notification fires once per discharge instead of every 15s.
local low_battery_notified = false

local function update_battery()
    awful.spawn.easy_async_with_shell(
        string.format(
            "cat %s/capacity 2>/dev/null; cat %s/status 2>/dev/null",
            BAT_PATH, BAT_PATH
        ),
        function(stdout)
            local cap, st = stdout:match("(%d+)%s*\n(%a+)")
            if not cap then
                battery_widget:set_text("")
                return
            end
            cap = tonumber(cap)

            local icon
            if st == "Charging" then
                icon = "⚡"
            elseif st == "Discharging" then
                icon = "🔋"
            elseif st == "Full" then
                icon = "🔌"
            else
                icon = "❓"
            end

            battery_widget:set_markup(string.format("%s <b>%s%%</b>", icon, cap))

            if st == "Discharging" and cap <= LOW_BATTERY_THRESHOLD then
                if not low_battery_notified then
                    naughty.notify({
                        preset = naughty.config.presets.critical,
                        title = "Low battery: " .. cap .. "%",
                        text = "Plug in the charger soon.",
                        timeout = 15,
                    })
                    low_battery_notified = true
                end
            else
                -- Reset once we're charging again or back above the threshold.
                low_battery_notified = false
            end
        end
    )
end

watch(
    string.format("cat %s/capacity", BAT_PATH),
    UPDATE_INTERVAL,
    function() update_battery() end
)

update_battery() -- initial paint so it's not blank on startup

return battery_widget
