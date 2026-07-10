local MovementManager = require(game.ServerScriptService.Modules.MovementManager)
local Events = game.ReplicatedStorage.Events

local SprintEvent = Events:WaitForChild("SprintEvent")

SprintEvent.OnServerEvent:Connect(function(player, sprinting)
	
	if sprinting then
		MovementManager:StartSprint(player)
	else
		MovementManager:StopSprint(player)
	end
	
end)