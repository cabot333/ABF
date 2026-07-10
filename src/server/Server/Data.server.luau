local Players = game:GetService("Players")

local Config = require(game.ServerScriptService.Modules.Config.Config)
local DataManager = require(game.ServerScriptService.Modules.DataManager)


Players.PlayerRemoving:Connect(function(player)
	DataManager:SavePlayerData(player)
end)

Players.PlayerAdded:Connect(function(player)
	DataManager:LoadPlayerData(player)
end)

game:BindToClose(function()
	for _, player in pairs(Players:GetPlayers()) do
		DataManager:SavePlayerData(player)
	end
end)

while true do

	task.wait(Config.AutoSaveInterval)

	for _, player in pairs(Players:GetPlayers()) do
		DataManager:SavePlayerData(player)
	end
end
