-- If LuaRocks is installed, make sure that packages installed through it are
-- found (e.g. lgi). If LuaRocks is not installed, do nothing.
pcall(require, "luarocks.loader")

-- Standard awesome library
local awful = require("awful")
require("awful.autofocus")

-- Theme handling library
local beautiful = require("beautiful")

-- Enable hotkeys help widget for VIM and other apps
-- when client with a matching name is opened:
require("awful.hotkeys_popup.keys")

-- Autostart stuffs
awful.spawn.with_shell("pgrep -x autostart.sh || /home/dat/.config/awesome/autostart.sh")

-- {{{ Error handling
require("config.error-handling")
-- }}}

-- {{{ Variable definitions
-- Themes define colours, icons, font and wallpapers.
beautiful.init("/home/dat/.config/awesome/theme.lua")
-- }}}

require("config.globals")   -- terminal, editor, modkey, layouts
require("config.menu")      -- main menu, launcher, menubar
require("config.wibar")     -- textclock, per-screen taglist/tasklist/wibox
require("config.bindings")  -- mouse + key bindings
require("config.rules")     -- client placement rules
require("config.signals")   -- client signal handlers
