
--screen recorder--
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd( "/home/smoke/.cargo/bin/fluxcap toggle --region"), { description = "Utilities: FluxCap region toggle" })

--mic toggle with fn+f4 button--
hl.bind("XF86Launch6", hl.dsp.exec_cmd("bash ~/.config/waybar/scripts/mic_toggle_click.sh"), { description = "Utilities: Mic toggle" })

--fan and performance control app--
hl.bind("XF86Presentation", hl.dsp.exec_cmd("/home/smoke/.config/hypr/hyprland/scripts/damx_toggle.py"), { description = "Utilities: DamX toggle" })

--discord workspace --
hl.bind("SUPER + D", hl.dsp.workspace.toggle_special("discord"), { description = "Workspace: Discord" }
)
--push windows to discord workspace--
hl.bind("SUPER + ALT + D",
    hl.dsp.window.move({ workspace = "special:discord", follow = false }), { description = "Window: Send to Discord workspace" })
    
-- hl.bind("ALT + B", hl.dsp.exec_cmd("bash ~/.local/bin/autoclick.sh"), { description = "Utilities: Brightness toggle" })
