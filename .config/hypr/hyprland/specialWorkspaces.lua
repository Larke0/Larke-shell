-- ~/Larke-shell/.config/hypr/hyprland/specialWorkspaces.lua
-- Special Workspace Assignment and Auto-Spawning Hooks

local auto_spawn = {
	["special:Whatsapp"] = "flatpak run com.rtosta.zapzap",
	["special:discord"] = "discord",
	["special:mixer"] = "pwvucontrol",
	["special:spotify"] = "spotify",
}

hl.on("workspace.created", function(ws)
	local cmd = auto_spawn[ws.name]
	if cmd and ws.is_empty then
		hl.exec_cmd(cmd)
	end
end)
