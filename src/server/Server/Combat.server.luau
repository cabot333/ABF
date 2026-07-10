local Players = game:GetService("Players")

local Events = game.ReplicatedStorage.Events
local MoveUseEvent = Events:WaitForChild("MoveUseEvent")
local RequestMoveEvent = Events:WaitForChild("RequestMoveEvent")
local CooldownEvent = Events:WaitForChild("CooldownEvent")

local Characters = require(game.ServerScriptService.Modules.Characters)
local CooldownManager = require(game.ServerScriptService.Modules.CooldownManager)
local CharacterManager = require(game.ServerScriptService.Modules.CharacterManager)
local HitboxManager = require(game.ServerScriptService.Modules.HitboxManager)
local DamageManager = require(game.ServerScriptService.Modules.DamageManager)
local KnockbackManager = require(game.ServerScriptService.Modules.KnockbackManager)

local AerialSlam = require(game.ServerScriptService.Modules.Handlers.AerialSlam)

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		HitboxManager:InitHitbox(character)
	end)
end)


MoveUseEvent.OnServerEvent:Connect(function(player, keybind)
	
	-- for current test
	CharacterManager:SetCharacter(player, "Hakari")
	-- 
	
	local playerChar = CharacterManager:GetCharacter(player)
	
	if not playerChar then return end
	
	local move = Characters[playerChar].Moves[keybind]
	
	if not move then
		warn("No move found:", playerChar, keybind)
		return
	end
	
	if not CooldownManager:CanUse(player, move.Name) then return end
	
	CooldownManager:StartCooldown(player, move.Name, move.Cooldown)
	CooldownEvent:FireClient(player, move, keybind)
	
	if move.Name == "AerialSlam" then
		AerialSlam:Execute(player, move)
	end
	
	--local animator = player.Character:WaitForChild("Humanoid"):WaitForChild("Animator")
	--local animTrack = animator:LoadAnimation(move.Animation)
	--animTrack:Play()
	--CooldownManager:StartCooldown(player, move.Name, move.Cooldown)
	
	local targets = DamageManager:ReturnTargets(player, move.StartupDelay, move.Hitbox)
	
	if #targets == 0 then return end
	
	
	DamageManager:Damage(targets, move)
	KnockbackManager:ApplyMoveKnockback(player, targets, move)
	
	
	
	
end)

-- also test move to diff dedicated gui server script later
RequestMoveEvent.OnServerEvent:Connect(function(player)

	CharacterManager:SetCharacter(player, "Hakari")

	local playerChar = CharacterManager:GetCharacter(player)

	if not playerChar then
		return
	end

	RequestMoveEvent:FireClient(player, Characters[playerChar])
end)