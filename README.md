~/.config/awesome/
├── rc.lua                    -- just requires everything below, in order
├── theme.lua                 
├── battery.lua               
├── autostart.sh              
├── volume.lua                
├── network.lua              
└── config/
    ├── error-handling.lua    -- startup/runtime error notifications
    ├── globals.lua           -- terminal, editor, modkey, layout list
    ├── menu.lua               -- main menu, launcher, menubar
    ├── wibar.lua              -- textclock, per-screen taglist/tasklist/wibox
    ├── bindings.lua           -- mouse + all key bindings
    ├── rules.lua              -- client placement/appearance rules
    └── signals.lua            -- titlebar, focus-border, sloppy-focus signals

To install: unzip and drop the contents into ~/.config/awesome/ (overwriting your existing files), then Mod4+Ctrl+r to reload.
