
--  Hyprland --
hl.on("hyprland.start", function()

    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    --  cliphist --
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    -- Custom app startup commands 
    hl.exec_cmd("nm-applet") -- Network manager applet
    hl.exec_cmd("blueman-applet") -- Bluetooth manager applet
    -- hl.exec_cmd("spicetify restore backup") -- Spotify launcher
    hl.exec_cmd("discord")-- Discord
    hl.exec_cmd("easyeffects -w") -- EasyEffects
    
    --waybar--
    hl.exec_cmd("./bin_waybar/waybar")
    hl.exec_cmd("swaybg -i Downloads/celestial_engravings.png ")
    -- dunst and mako --
    hl.exec_cmd("killall dunst mako; swaync")
    hl.exec_cmd("swayosd-server")
    -- swaync--
    hl.exec_cmd("swaync")
    hl.exec_cmd("hyprpaper")

    -- Twalker --
    hl.exec_cmd("walker --gapplication-service")
    hl.exec_cmd("systemctl --user restart elephant.service")

end)

-- Former exec (not exec-once)
hl.exec_cmd("hyprctl dispatch submap global")

